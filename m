From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] stdenv modularization
Date: Fri, 29 Aug 2014 08:10:48 +0000
Message-ID: <3847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should **not merge** this or any non-essential big changes until we stabilize the current staging branch and merge into master. There are still those new security updates in staging.

This is @edolstra's branch moving some parts from setup.sh. IMHO even after that the file was too big and difficult to comprehend by those not knowing it, so I split it even more in 7b2c0e3a61.

Now the script is a concatenation of 16 scripts by default, referenced from https://github.com/vcunat/nixpkgs/blob/7b2c0e3a612a0325e4fad3989727f5f1b7be51f4/pkgs/stdenv/generic/default.nix, and those default scripts are located in the generic stdenv definition instead of the location for optional setup hooks.
- This change is _not_ needed for the multiple-output stuff, in case you dislike the splitting in general.
- I found a `$_PATH` reference which seems an unneeded leftover, but kept it for now. https://github.com/vcunat/nixpkgs/blob/7b2c0e3a612a0325e4fad3989727f5f1b7be51f4/pkgs/stdenv/generic/default-builder/setup.sh#L60
- I tested this by rebuilding the whole stdenv to guard against typos.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3847
base-commit: 1f2b636ff62ed6df735c6ee187f495c6371d9283
