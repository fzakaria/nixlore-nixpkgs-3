From: "Llammissar" <Llammissar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build of a Docker image misplaces env symlink
Date: Wed, 24 Jan 2018 19:08:00 +0000
Message-ID: <34240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34240
X-GitHub-Login: Llammissar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I build a new image that includes `pkgs.coreutils`, the resulting tree doesn't have /usr/bin/env (or, indeed, /usr at all).  This breaks pretty much everything written since people learned to use /usr/bin/env to portably find interpreters.  A normal NixOS install has this symlink, so I think it's entirely reasonable to expect it in an image too.

### Steps to reproduce
Build this image:
```
  repro = buildImage {
    name = "repro";
    tag = "latest";
    contents = [
      pkgs.sysvinit
      pkgs.bashInteractive
      pkgs.coreutils
    ];
    config = {
      Cmd = ["/sbin/init"];
    };
  };
```
Load, run, and get a shell in the resulting image and you can see
```
bash-4.4# type env
env is hashed (/bin/env)
bash-4.4# ls /usr
ls: cannot access '/usr': No such file or directory
```

## Technical details
Not sure if it's relevant to this case, but here's the other details
```
[6s] jwe29@jwe29-desktop ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 3.13.0-107-generic, Ubuntu, 14.04.5 LTS, Trusty Tahr`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jwe29): `"nixpkgs-18.03pre125190.2f6b88551ba"`
 - nixpkgs: `/home/jwe29/.nix-defexpr/channels/nixpkgs`
```
(Yes, it's an old release.  Not my choice.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34240
