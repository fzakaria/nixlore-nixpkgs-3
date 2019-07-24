From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certain paths don't link if multi outputs are used
Date: Wed, 24 Jul 2019 08:27:53 +0000
Message-ID: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I've opened a thread on the forums about the issue](https://discourse.nixos.org/t/cant-find-a-way-to-install-gnumake-info-files-to-user-environment/3534) but getting no replies I hope I can get some attention here. I'd be happy to contribute a fix but I don't know even where to look..

### Describe the bug

Trying to install GNU's make info manuals to my user environment via `nix-env -iA nixos.gnumake.info` but from some reason they are not found in my `~/.nix-profile/share/info`.

### To Reproduce

Steps to reproduce the behavior:

```
nix-env -iA nixos.gnumake.info
ls -l ~/.nix-profile/share/info/make*
```

### Expected behavior

`make*` files are found.

**Additional context**

I tried the following commands / workarounds but non helped:

1. Running `nix-env -iA nixos-unstable.gnumake.all`
2. Running `nix-env -iA nixos-unstable.gnumake` while `gnumake`'s `meta.outputsToInstall` is overrided in my `~/.config/nixpkgs/config.nix` to include `"info"` as so:

```
    gnumake = pkgs.gnumake.overrideAttrs (oldAttrs: rec {
      meta.outputsToInstall = [ "info" "out" ];
    });
```

As explained [here](https://nixos.org/nixpkgs/manual/#sec-multiple-outputs-installing).

I can see the package's info files in `/nix/store/...-gnumake-info/share/info/` but from some reason they are not linked to my profile! This problem is there for every package with and `"info"` output (e.g (using `git grep` in nixpkgs) `groff.info`).

### Metadata

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.2, NixOS, 19.09pre186326.62cb4f72282 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186326.62cb4f72282"`
 - channels(doron): `"nixos-unstable-19.09pre186326.62cb4f72282"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65325
