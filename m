From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc + vaapi?
Date: Thu, 21 Sep 2017 12:48:04 +0000
Message-ID: <29641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Does videolan + vaapi works for anyone? What configuration do you use?
This is what I use for mpv and it works
```
hardware.opengl.extraPackages = [ pkgs.vaapiIntel ];
mpv --hwdec=vaapi
```
I wasn't able to enable vaapi in vlc. Here's the test videos:
https://www.base-n.de/webm/outc.webm
http://4kmedia.org/lg-nasa-hdr-4k-demo/ HVEC 10-bit, 709Mb

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29641
