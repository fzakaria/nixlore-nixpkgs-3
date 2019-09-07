From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: init at 0.2.0
Date: Sat, 07 Sep 2019 19:28:49 +0000
Message-ID: <68279.c529139898@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279#issuecomment-529139898
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` diff
diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 03bc70ff643..607b87e0059 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper, openssl }:
+{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper, openssl, pkg-config }:
 
 with rustPlatform;
 
@@ -21,6 +21,8 @@ buildRustPackage rec {
 
   buildInputs = [ makeWrapper openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
   RUST_SRC_PATH = rustPlatform.rustcSrc;
 
   # installPhase = ''
```

This allows me to continue with the build, but fails eventually with other, code-based errors.
