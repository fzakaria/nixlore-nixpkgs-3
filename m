From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] added popcorntime package
Date: Fri, 19 Jun 2015 21:43:39 +0000
Message-ID: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds popcorntime to nixpkgs. Popcorntime is based on node-webkit and is distributed as a .tar.xz, which includes:
- `package.nw`: a zip including all html/css/js
- `Popcorn-Time`: a concatonation of the `nw` binary and `package.nw`
-  `libffmpegsumo.so`: library from Chrome containing the right codecs
- `nw.pak`: a required file related to node-webkit

`Popcorn-Time`, `nw.pak` and `libffmpegsumo.so` must be located in the same directory so that node-webkit will use these files. This is why I used a wrapper script.

The `Popcorn-Time` binary does not run on NixOS, since it links to different library/paths. I build a new `Popcorn-Time` binary from the `nw` binary of NixOS.

I realize using binaries like this isn't the best way to go. I have tried to build `package.nw` through nix, but this took quite a bit of work and reworking the build system (bower + grunt + npm). It eventually didn't result in a correct output (runtime javascript errors).
The work on this can be found here: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-source

I've also tried to use `libffmpegsumo.so` of node-webkit in nixpkgs (`${node_webkit_0_9}/share/node-webkit/libffmpegsumo.so`), but it somehow isn't compatible with Popcorntime. In this case the video player does not load correctly. It should be possible to build this file through nix, but I saw this also wasn't the case for node-webkit package. Let me know what is right here.

---

Binary-based version: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-binary
Source-based version: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-source

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8423
base-commit: 6532863ac4328f5f65edc179b4b98cefbec02267
