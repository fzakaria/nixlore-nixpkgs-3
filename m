From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgitPrivate does not construct reproducible derivation
Date: Tue, 28 Aug 2018 06:16:26 +0000
Message-ID: <45694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45694
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fetchgitPrivate` takes in nix paths like `ssh-config-file` and `ssh-auth-sock`, both of which are essentially side effects leaking into the building process. It constructs irreproducible derivations when it is built against an alternative nix store location where references to `<ssh-config-file>` and `<ssh-auth-sock>` are shielded from the `chroot`ed building environment. This shows that `fetchgitPrivate` is **impure**.

What it should do is to take derivations for SSH config files and secret keys, and while building use the secret keys with right permissions set on them and the config files for `ssh`.

### Steps to reproduce
```
nix build -I ssh-config-file=... -I ssh-auth-sock=$SSH_AUTH_SOCK
```
with a `default.nix`
```nix
with import <nixpkgs> { };
fetchgitPrivate {
  url = "git@github.com ...";
  rev = "master";
  sha256 = "<some-sha256>";
}
```
will complain that the config file is not found in the build environment.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

`nix 2.0.4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45694
