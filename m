From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't compile gtk2hs-buildtools with GHCJS
Date: Sun, 09 Aug 2015 10:00:11 +0000
Message-ID: <9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9175
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p haskell.packages.ghcjs.gtk2hs-buildtools
these derivations will be built:
/nix/store/kqvh2f16kyhj3gda7ylrd6zfc6hjxyy6-gtk2hs-buildtools-0.13.0.4.drv
building path(s) ‘/nix/store/2b37yylh64alvpw43wb2xln688qkmq3s-gtk2hs-buildtools-0.13.0.4’
...
...
...
Linking dist/build/gtk2hsHookGenerator/gtk2hsHookGenerator.jsexe (Main,Paths_gtk2hs_buildtools)
Preprocessing executable 'gtk2hsC2hs' for gtk2hs-buildtools-0.13.0.4...

c2hs/base/general/Binary.hs:408:2:
     error: #error "unsupported sizeof(HsInt)"
     #error "unsupported sizeof(HsInt)"
      ^
builder for ‘/nix/store/kqvh2f16kyhj3gda7ylrd6zfc6hjxyy6-gtk2hs-buildtools-0.13.0.4.drv’ failed with exit code 1
error: build of ‘/nix/store/kqvh2f16kyhj3gda7ylrd6zfc6hjxyy6-gtk2hs-buildtools-0.13.0.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

The same package can be compiled with `ghc7102`. 

I'm using nixpkgs master(`715e77`). This problem makes GHCJS pretty much unusable since it's a dependency of `ghcjs-dom`.

I'm not sure that it's a bug on `nixpkgs` or `gtk2hs-buildtools` or `ghcjs`. Will move the issue if necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9175
