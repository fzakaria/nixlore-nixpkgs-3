From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 20 Jan 2018 18:13:56 +0000
Message-ID: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@michaelpj @Ericson2314 If you do an overrideAttrs in a overlay, it gets applied twice.

### Steps to reproduce

Here is an example.  Say we wanted to overlay gnupatch to pass "--disable-merge" to the configure routine.  We would write the following overlay (i.e., put this in *~/.config/nixpkgs/overlays/gnupatch.nix*)
```nix
self: super:  {
  gnupatch = super.gnupatch.overrideAttrs (old: {
    configureFlags = old.configureFlags or [] ++ [ "--disable-merge" ];
  });
}
```
But look what happens when we evaluate it
```bash
nix-instantiate --eval --expr '(import <nixpkgs> {}).gnupatch.configureFlags'
```
```nix
[ "--disable-merge" "--disable-merge" ]
```
Adding `trace` calls shows that the close passed to `overlayAttrs` get invoked twice even though the overlay itself only gets invoked once.
```nix
builtins.trace "overlay invoked" (
  self: super: {
    gnupatch = builtins.trace "gnupatch invoked" (
      super.gnupatch.overrideAttrs (builtins.trace "override invoked" (
        old: {
          configureFlags = builtins.trace (old.configureFlags or []) (
            old.configureFlags or [] ++ [ "--disable-merge" ]
          );
        }
      ))
    );
  }
)
```
```bash
nix-instantiate --eval --expr '(import <nixpkgs> {}).gnupatch.configureFlags'
```
```nix
trace: overlay invoked
trace: gnupatch invoked
trace: gnupatch invoked
trace: override invoked
trace: override invoked
trace: [ ]
trace: [ "--disable-merge" ]
[ "--disable-merge" "--disable-merge" ]
```
It is almost as if `overrideAttrs` has somehow pulled in the final desired `gnupatch` expression (i.e., the already overriden one) and then applied the override to it again (giving it twice applied) despite the fact that it was taken from the prior `gnupatch` expression (i.e., `super.gnupatch.overrideAttr`).

Note that this isn't a simple case of `self` and `super` being mixed up.  Switching them gives an infinite recursion error as expected.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

> - system: `"x86_64-linux"`
> - host os: `Linux 4.9.72, NixOS, 17.09.2484.3aec59c99ff (Hummingbird)`
> - multi-user?: `yes`
> - sandbox: `no`
> - version: `nix-env (Nix) 1.12pre5788_e3013543`
> - channels(root): `"nixos-17.09.2484.3aec59c99ff"`
> - channels(tyson): `""`
> - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34086
