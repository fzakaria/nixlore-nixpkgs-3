From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake: make overriding the install path easier
Date: Sun, 16 Sep 2018 14:09:31 +0000
Message-ID: <46742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46742
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to test the installPhase in a nix-shell, I usually do export out=$PWD/toto (export dev=$PWD/dev etc for each output).

Now I did the same with a cmake-based project but the install folder remained the same, e.g., /nix/store/xxxxx . According to 
https://github.com/NixOS/nixpkgs/blob/d499b7d821106964581cbb6eab5354fbdf7a6847/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L29
it's expected since the hook utilizes $prefix instead of $out. exporting $prefix from the shell is useless since nixpkgs overrides it somewhere it seems.

In order to make the UI more consistent, would it be possible to replace the $prefix via $out ? Is there a reason not to ? 

The alternative is to set `dontAddPrefix` and append to cmakeFlags -DCMAKE_INSTALL_PREFIX. Rather cumbersome when it's a matter of exporting out=/tmp for most programs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46742
