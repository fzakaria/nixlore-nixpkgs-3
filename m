From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is null while a set was expected, at linux/nvidia-x11/generic.nix
Date: Sun, 31 Dec 2017 09:18:01 +0000
Message-ID: <33234.c354593573@nixpkgs.nixlore.dev>
In-Reply-To: <33234@nixpkgs.nixlore.dev>
References: <33234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33234#issuecomment-354593573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parts of nvidia driver are built without kernel, in which case `kernel.moduleBuildDependencies` should not be added.

The following fixes the issue:
```diff
@@ -62,7 +62,7 @@ let
 
     libPath = makeLibraryPath [ xorg.libXext xorg.libX11 xorg.libXv xorg.libXrandr zlib stdenv.cc.cc ];
 
-    nativeBuildInputs = [ perl nukeReferences ] ++ kernel.moduleBuildDependencies;
+    nativeBuildInputs = [ perl nukeReferences ] ++ optionals (!libsOnly) kernel.moduleBuildDependencies;
 
     disallowedReferences = optional (!libsOnly) [ kernel.dev ];
 
```
