From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudioWrapper is broken
Date: Wed, 10 Jan 2018 15:22:45 +0000
Message-ID: <33702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33702
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
rstudio installed via `nixpkgs.rstudioWrapper` is broken.

### Steps to reproduce
```
$ nix-shell -p rstudioWrapper --pure --run rstudio
This application failed to start because it could not find 
or load the Qt platform plugin "xcb" in "".

Reinstalling the application may fix this problem.
```
The same goes for installing `rstudioEnv` as described in the [manual](https://nixos.org/nixpkgs/manual/#rstudio).
The following does however work:
```
$ nix-shell -p rstudio --pure --run rstudio
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.74, NixOS, 17.09.2630.81373e421e8 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(sepp): `"nixos-17.09-17.09.2498.a9ffb7b0b5a, nixpkgs-17.09.2498.a9ffb7b0b5a"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/k6jyklha15pssnnjnpdzqlgnm5a8gn06-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33702
