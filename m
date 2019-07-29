From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: wrap QT application to fix xcb plugin abort
Date: Mon, 29 Jul 2019 22:36:09 +0000
Message-ID: <65559.c516188215@nixpkgs.nixlore.dev>
In-Reply-To: <65559@nixpkgs.nixlore.dev>
References: <65559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65559#issuecomment-516188215
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all that's needed:

```diff
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 0990062bf02..983bdff106e 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -1,4 +1,5 @@
 { config, stdenv
+, mkDerivation
 , fetchFromGitHub
 , cmake
 , fdk_aac
@@ -34,7 +35,7 @@
 
 let
   optional = stdenv.lib.optional;
-in stdenv.mkDerivation rec {
+in mkDerivation rec {
   name = "obs-studio-${version}";
   version = "23.2.1";
 
```

But? What's that `mkDerivation`? It comes from using `libsForQt5.callPackage` instead of the more common `callPackage`.

In the case of `obs-studio` it's already happening.

![image](https://user-images.githubusercontent.com/132835/62087413-9f759100-b22f-11e9-9b97-34c67925cbe9.png)
