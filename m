From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install -I is broken
Date: Sun, 01 Oct 2017 15:33:37 +0000
Message-ID: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
```
$ cat /mnt/etc/nixos/configuration.nix
{ imports = [ <overlay> ]; }
$ nixos-install -I overlay=/tmp/overlay
error: file ‘overlay’ was not found in the Nix search path (add it using $NIX_PATH or -I)
```
## Technical details

* System: 18.03pre116572.9824ca6975 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre116572.9824ca6975"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29986
