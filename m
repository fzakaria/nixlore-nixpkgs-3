From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxfort: fix strictDeps attribute
Date: Sat, 19 Dec 2026 18:46:03 +0000
Message-ID: <601480.c7872720675@nixpkgs.nixlore.dev>
In-Reply-To: <601480@nixpkgs.nixlore.dev>
References: <601480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601480#issuecomment-7872720675
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3 is required to run the build script

```diff
diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 062cf4266cee..bdaf42e5c860 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   meson,
   ninja,
+  python3,
   python3Packages,
   gitMinimal,
   testers,
@@ -29,10 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     gitMinimal
+    python3
   ];
 
   preConfigure = ''
-    patchShebangs ci/isdir.py
+    patchShebangs --build ci/isdir.py
   '';
 
   nativeCheckInputs = with python3Packages; [ cram ];
```
