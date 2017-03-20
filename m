From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reintroduce pijul (at 0.3.0)
Date: Mon, 20 Mar 2017 09:03:09 +0000
Message-ID: <24113.c287705116@nixpkgs.nixlore.dev>
In-Reply-To: <24113@nixpkgs.nixlore.dev>
References: <24113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24113#issuecomment-287705116
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, the `Security` framework is needed:

```
diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 1b1a54da00..cef0f23f91 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, rustPlatform, perl }:
+{ stdenv, darwin, fetchurl, rustPlatform, perl }:
 
 with rustPlatform;
 
@@ -13,7 +13,10 @@ buildRustPackage rec {
 
   sourceRoot = "pijul/pijul";
 
-  buildInputs = [ perl ];
+  buildInputs = [ perl ]
+  ++ stdenv.lib.optionals stdenv.isDarwin
+  (with darwin.apple_sdk.frameworks; [ Security ])
+  ;
 
   doCheck = false;
   
```
