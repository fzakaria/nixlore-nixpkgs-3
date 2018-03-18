From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Sun, 18 Mar 2018 01:31:10 +0000
Message-ID: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

this extends the PR from https://github.com/NixOS/nixpkgs/pull/35636 which got reverted and does many cleanups.

* [x] the `emscriptenVersion` is a global attribute which is used for `emscripten` and `emscripten-fastcomp` (this was a requirement from kripken)
* [x] made some `emscripten` tests working so we know the toolchain is working on nixpkgs
* [x] fix emscriptenPackages.libxml2
* [x] fix emscriptenPackages.zlib
* [x] fix emscriptenPackages.xmlmirror, seems libz can't be found ... and the cause was the order of libraries supplied to the dynamic linker... stupid!
* [x] updated to 1.37.36, fully working for emscriptenPackages now
* [x] rewrite that `python` must not be included in each emscriptenPackage manually, but instead add it from pkgs/development/em-modules/generic/default.nix
* [x] force users to implement tests & make sure users understand why this is important
* [x] add a test to json_c
* [x] add a test to zlib

* [x] refactor the code: check dependencies once more, might have added unneded stuff
* [x] add documentation
    * [x] document the .emscripten behaviour
    * [x] add section on how to use `nix-shell` with emscripten and how to use emcc there to build the test and debug the stuff
    * [x] add HOME=$TMPDIR explanation
    * [x] add export EMCC_DEBUG=2 explanation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37291
base-commit: 856bbf010a3241bb3c3467d8cba740863350327d
