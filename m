From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes.el fails to build
Date: Fri, 07 Jun 2019 19:34:40 +0000
Message-ID: <62834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62834
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The emacs package "kubernetes" fails to build.

```
Done (Total of 27 files compiled, 2 skipped)
Searching for program: No such file or directory, git
builder for '/nix/store/walfx3q38f4vr9l94i0fyj4m3c71swnl-emacs-kubernetes-20190327.1744.drv' failed with exit code 255
error: build of '/nix/store/walfx3q38f4vr9l94i0fyj4m3c71swnl-emacs-kubernetes-20190327.1744.drv' failed
```


### Steps to reproduce

`nix-build -A emacs26PackagesNg.kubernetes`

## Technical details

```
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.7-hardened, NixOS, 19.09.git.7dc8413 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre182062.1dc26c32edf"`
 - channels(nequi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62834
