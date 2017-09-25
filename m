From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libproxy and network-manager-applet depend on webkitgtk
Date: Mon, 25 Sep 2017 13:56:43 +0000
Message-ID: <29775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29775
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See commits 7903ccbdf803bcca53fb4c695d11c32bd435ca4f (network-manager-applet) and 43c0530ca6017dea25e0676cbcf4059dbb7e5d08 (libproxy). Depending on webkitgtk is extremely undesirable because it has a huge closure size (~half a gigabyte, including two versions of GTK+)  and takes forever to build.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: 17.09beta1146.e075c65956
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29775
