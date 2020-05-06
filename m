From: "dawagner" <dawagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-rtsp-server pkgconfig file is buggy
Date: Wed, 06 May 2020 15:22:38 +0000
Message-ID: <87110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87110
X-GitHub-Login: dawagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/.../lib/pkgconfig/gstreamer-rtsp-server-1.0.pc contains:
includedir=/nix/store/...//nix/store/.../include/gstreamer-1.0

Steps to reproduce the behavior:
Develop something using gst-rtsp-server and try to compile it with nix.

Applying the same patch as for all the other gstreamer packages (e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gstreamer/core/fix_pkgconfig_includedir.patch) Fixes the issue. I might submit a PR but I've not contributed to nixpkgs and am nix newbie.

cc @bkchr as the documented maintainer, cc @dtzWill as the latest commiter.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.16-300.fc29.x86_64, Fedora, 29 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(deubeuliou): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/deubeuliou/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87110
