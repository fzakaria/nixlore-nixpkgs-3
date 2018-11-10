From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add "emulator" function to systems
Date: Sat, 10 Nov 2018 23:49:47 +0000
Message-ID: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exeWrapper is based on meson's exe_wrapper idea. Basically, it will give you an emulator that can run whatever executable you want. It is useful for instance in "waf" build systems that expect a "--cross-execute" flag to run some configuration tests. We can use QEMU to emulate Linxux systems. On windows systems we can use WINE.

I am hoping this is useful in more things, for instance running, some tests in the emulator when doing cross compilation.

The QEMU system should be able to run Linux. Running ```pkgs.exeWrapper { config = "aarch64-unknown-linux-gnu"; }```, will give you a bash script to emulate an aarch64 system. I have already rewritten the Nixpkgs cross tests to use this (and can probably add them to release-cross.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50212
base-commit: 1cd300e57b35b5e075a56ba9bea348f209620191
