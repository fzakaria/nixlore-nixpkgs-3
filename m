From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM cross compilation should support C++
Date: Thu, 11 Apr 2019 17:52:40 +0000
Message-ID: <59325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59325
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Bootstrapping libc++ has proven especially hard for me. Apparently the libc++ build scripts assume you have a libc++. This can be tested by trying out the useLLVM flag with some C++ program:
```
nix-build -E '(import <nixpkgs> {
  crossSystem = { config = "armv7l-unknown-linux-musleabihf"; useLLVM = true; };
}).nix'
```
/cc @ericson2314 @dtzWill

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59325
