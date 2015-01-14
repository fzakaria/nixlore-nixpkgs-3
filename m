From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do I regenerate hackage-packages.nix?
Date: Wed, 14 Jan 2015 11:50:21 +0000
Message-ID: <5765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5765
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti,

How does one regenerate `hackage-packages.nix`? I'm at `nixpkgs` 50640b18faa427890835fa3595317546c376243d and I've installed `cabal2nix` from this checkout. I see this gives me a `hackage2nix`, but when I run this I get a lot of differences that aren't just version changes. E.g.,

``` diff
   "ALUT" = callPackage
-    ({ mkDerivation, base, freealut, OpenAL, OpenGL }:
+    ({ mkDerivation, alut, base, OpenAL, OpenGL }:
      mkDerivation {
        pname = "ALUT";
        version = "2.3.0.2";
        sha256 = "02kfyb4g7sfjfzqlddxqbjffrj4a0gfrzkisdpbj2lw67j1gq5dp";
        buildDepends = [ base OpenAL OpenGL ];
-       extraLibraries = [ freealut ];
+       extraLibraries = [ alut ];
        configureFlags = [ "-fusenativewindowslibraries" ];
        homepage = "https://github.com/haskell-openal/ALUT";
        description = "A binding for the OpenAL Utility Toolkit";
        license = stdenv.lib.licenses.bsd3;
-     }) { inherit (pkgs) freealut;};
+     }) { alut = null; };
```

Any idea what I'm doing wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5765
