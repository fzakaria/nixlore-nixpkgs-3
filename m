From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.gnome-calculator doesn't build due to glib 2.48.2 bugfix bump
Date: Mon, 22 Aug 2016 14:12:48 +0000
Message-ID: <17912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17912
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build '<nixpkgs>' -A gnome3.gnome-calculator` fails on `master`.

I've bisected the issue to 532f88cd3a568a18b4dc8f1b5dc39baae94b3374 (glib 2.48.1->2.48.2 bugfix revision) but don't know how to fix (Googling doesn't really help).

Build output:
```
  CCLD     libcalculator.la
make[1]: Leaving directory '/tmp/nix-build-gnome-calculator-3.20.2.drv-0/gnome-calculator-3.20.2/lib'
Making all in src
make[1]: Entering directory '/tmp/nix-build-gnome-calculator-3.20.2.drv-0/gnome-calculator-3.20.2/src'
make[1]: *** No rule to make target 'history-entry.ui', needed by 'resources.c'.  Stop.
make[1]: Leaving directory '/tmp/nix-build-gnome-calculator-3.20.2.drv-0/gnome-calculator-3.20.2/src'
make: *** [Makefile:427: all-recursive] Error 1
builder for ‘/nix/store/ly4pc321667bn8cdphm0bz7dq6kd0d0v-gnome-calculator-3.20.2.drv’ failed with exit code 2
```
We're probably not going to revert `glib` for this but at the same time this holds back `tests.gnome3` which holds back `nixos-unstable` release so we should address this.

If we can't find the solution maybe we can temporarily remove `gnome-calculator` from Gnome's default packages?

cc @lethalman @DamienCassou @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17912
