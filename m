From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake 3.10 fails to build due to patch conflict
Date: Mon, 11 Jun 2018 00:56:51 +0000
Message-ID: <41816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41816
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of 41cdec2e513dbf78ab0fae5a493f0f8b1354ca5e `cmake.override { majorVersion = "3.10"; }` fails to build due to a patch conflict.

### Steps to reproduce
```
builder for '/nix/store/ia59qhay4vmajlz5y7afiqzmzrjrgvd5-cmake-3.10.2.drv' failed with exit code 1; last 10 log lines:
  applying patch /nix/store/km0lihlpv8qlm35ghmdmj8kl84yzfs0d-search-path-3.9.patch
  patching file Modules/Platform/UnixPaths.cmake
  Hunk #2 succeeded at 40 with fuzz 2.
  patching file Modules/Platform/WindowsPaths.cmake
  applying patch /nix/store/m61b5r6x0q2dj6fllajb3c4akcmay4ck-application-services.patch
  patching file Source/cmGlobalXCodeGenerator.cxx
  Reversed (or previously applied) patch detected!  Assume -R? [n] 
  Apply anyway? [n] 
  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file Source/cmGlobalXCodeGenerator.cxx.rej
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41816
