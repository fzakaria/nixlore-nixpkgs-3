From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isDir in pkgs/top-level/impure.nix always succeeds if path exists
Date: Sun, 18 Mar 2018 16:39:47 +0000
Message-ID: <37332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37332
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `isDir` function [defined in pkgs/top-level/impure.nix](https://github.com/NixOS/nixpkgs/blob/0c368ef02f40fdc01641959be0d6a3ee8c1df5ff/pkgs/top-level/impure.nix#L43) will always succeed if the path exists, even if the path is not a directory. This makes it impossible to supply a `overlays.nix` with a list of overlays [as documented](https://nixos.org/nixpkgs/manual/#sec-overlays-install):
> If the path is a file, then the file is imported as a Nix expression and used as the list of overlays.

Instead `overlays.nix` will succeed the the `isDir` check, because `builtins.pathExists (path + "/.")` does not work as intended.

### Steps to reproduce

```
matthijs> echo $NIX_PATH
nixpkgs-overlays=/etc/nixpkgs/overlays.nix:nixpkgs=/wheel/fork/nixpkgs

matthijs> readlink -f /etc/nixpkgs/overlays.nix
/wheel/proj/nixcfg-shared/config/overlays.nix

matthijs> [[ -d /wheel/proj/nixcfg-shared/config/overlays.nix ]]
[1] (i.e. exit code of 1)

matthijs> [[ -f /wheel/proj/nixcfg-shared/config/overlays.nix ]]
(i.e. exit code of 0)

nix-repl> builtins.pathExists (/wheel/proj/nixcfg-shared/config/overlays.nix + "/.")
true

nix-repl> builtins.pathExists (/wheel/proj/nixcfg-shared/config + "/.")
true

nix-repl> builtins.pathExists (/wheel/proj/nixcfg-shared/config2 + "/.")
false
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.116, NixOS, 17.09.git.4daffb9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0` (from nixos-unstable around 5 Mar)
 - channels(root): `""`
 - channels(matthijs): `""`
 - nixpkgs: `/wheel/fork/nixpkgs` (nixos-17.09 around 22 Feb)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37332
