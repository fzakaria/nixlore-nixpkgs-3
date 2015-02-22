From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbluray: fix aacs support
Date: Sun, 22 Feb 2015 04:00:22 +0000
Message-ID: <6506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6506
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 3 issues found when trying to play aacs encoded blurays with a player such as vlc, via libbluray.
- libbluray searches for the BDJ jarfile in an impure location. Added a patch for that.
- jdk home was not set correctly for BDJ
- libbluray couldn't find libaacs

As withAACS is an optional flag, set to false by default, travis output will not be helpful. Tested with vlc (and bomi) with the command below. If you want to decode commerical bluray's then you need to download a ~/.config/aacs/KEYDB.cfg file. A warning that that decryption may or may not be legal in your country.
```
nix-build -E 'with import '<nixpkgs>' {}; vlc.override { libbluray = libbluray.override { withAACS = true; }; }'
```
Maintainer: @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6506
base-commit: d15d0bebc3950a2a1494a5b5fbb34b6507d176d8
