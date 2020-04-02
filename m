From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yadm: install from build directory instead of $src
Date: Thu, 02 Apr 2020 00:41:20 +0000
Message-ID: <84062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84062
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed while trying to use substituteInPlace from prePatch that my changes
weren't applying to the installed copy.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

You can see this by adding something silly like:
```
prePatch = ''
  substituteInPlace yadm --replace "Tim Byrne" "Bim Tyrne"
'';
postInstall = "diff -u yadm $out/bin/yadm | head";
```
Which, in the build output, looks like:
```
building
Overwrote '/private/var/folders/8g/qgvf93_s1_b40dd8nhsvqk_m0000gn/T/nix-build-yadm-2.4.0.drv-0/source/yadm'
installing
--- yadm        2020-04-02 00:05:55.973420427 +0000
+++ /nix/store/czxzg7xd8hsnk4r1za7biiyvkb5wh28s-yadm-2.4.0/bin/yadm     2020-04-02 00:05:55.990144968 +0000
@@ -1,6 +1,6 @@
 #!/bin/sh
 # yadm - Yet Another Dotfiles Manager
-# Copyright (C) 2015-2020 Bim Tyrne
+# Copyright (C) 2015-2020 Tim Byrne
 
 # This program is free software: you can redistribute it and/or modify
 # it under the terms of the GNU General Public License as published by
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84062
base-commit: 8234f4ab49a071a20348e67f6da7ce2cc923f017
