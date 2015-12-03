From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: libbfd references _libintl_dgettext but doesn't link linbintl
Date: Thu, 03 Dec 2015 02:35:42 +0000
Message-ID: <11420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11420
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> strings /nix/store/w13w0ww1s521g9xvqa7w133s2b2l84bs-binutils-2.23.1/lib/libbfd-2.23.1.dylib
dyld: lazy symbol binding failed: Symbol not found: _libintl_dgettext
  Referenced from: /nix/store/ga4nf93w2cs8havsl83lgqqzl99arxir-binutils-2.23.1/lib/libbfd-2.23.1.dylib
  Expected in: flat namespace

dyld: Symbol not found: _libintl_dgettext
  Referenced from: /nix/store/ga4nf93w2cs8havsl83lgqqzl99arxir-binutils-2.23.1/lib/libbfd-2.23.1.dylib
  Expected in: flat namespace

zsh: trace trap  strings
```

```
> otool -L /nix/store/w13w0ww1s521g9xvqa7w133s2b2l84bs-binutils-2.23.1/lib/libbfd-2.23.1.dylib
/nix/store/w13w0ww1s521g9xvqa7w133s2b2l84bs-binutils-2.23.1/lib/libbfd-2.23.1.dylib:
        /nix/store/w13w0ww1s521g9xvqa7w133s2b2l84bs-binutils-2.23.1/lib/libbfd-2.23.1.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/nrvybmwcijppnmgq1nwxsnr0vlq17bji-Libsystem-1197.1.1/lib/libSystem.dylib (compatibility version 1.0.0, current version 1197.1.1)
        /nix/store/340y92ixpcq20w59928np2k3bbc8gd6x-zlib-1.2.8/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.8)
```

I'm not really sure why this would happen or how to go about dealing with this. Any tips?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11420
