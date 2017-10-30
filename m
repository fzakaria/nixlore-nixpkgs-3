From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config not pure, depends on umask setting
Date: Mon, 30 Oct 2017 08:49:00 +0000
Message-ID: <30954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30954
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-generate-config` doesn't force correct permissions to `etc`. It seems to use root account's `umask` setting. This may cause problems when installing NixOS from an existing NixOS installation in which the root account `umask` has been modified. Maybe this isn't considered a bug but I would expect `nixos-generate-config` to be pure in the sense that it creates the same output regardless of `umask` setting of the user. I think `nixos-install` doesn't have this issue.

### Steps to reproduce

I have the following umask:
```
# umask
0027
```
I generate configuration:
```
# nixos-generate-config --root /mnt/
```
Permissions are incorrect:
```
# ls -l /mnt/
total 4
drwxr-x--- 3 root root 4096 Oct 30 10:40 etc
```
`etc` should be readable+executable for others.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version 
18.03.git.66b63d2 (Impala)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03.git.66b63d2f5a4"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30954
