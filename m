From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Tue, 31 May 2016 16:46:24 +0000
Message-ID: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling to arm and most of every other target was broken by the closure-size merge.

Here're fixes for ARMv5 and 7, tested on a some packages from the small set that are actually cross-compilable to begin with.

I also disposed of builder.sh for glibc, as its only contents were a couple of hooks that I just moved into nix. I did this so that the cross/native differentiation  was a bit cleaner.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15867
base-commit: 961164a8a7986041e5c1022888c9a6f4925135ff
