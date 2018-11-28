From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross compilation: xxx-config binaries
Date: Wed, 28 Nov 2018 12:23:02 +0000
Message-ID: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that use the `xxx-config` pattern like `pcre` or `freetype` don't work correctly with the current cross-compilation infrastructure:

```
$ nix build -f. pkgsCross.aarch64-multiplatform.buildPackages.pcre.dev
$ result-dev/bin/pcre-config  --prefix
/nix/store/f9qd7k92z355vjxzyry6dhgq2s7gin3x-pcre-8.42
```

The output refers to the pcre prefix from buildPackages, but this is not what packages that want to cross compile expect (it would need to refer to the cross-compiled pcre).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51176
