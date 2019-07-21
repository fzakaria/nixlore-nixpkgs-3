From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 21 Jul 2019 20:10:33 +0000
Message-ID: <65213.c513583816@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-513583816
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since glibc has a `static` output, `glibc.static` already exists (and is a derivation, not a boolean).

It is not my intention the add a `static` flag to every derivation, the flag should only be part of `stdenv`. If the former does happen nonetheless, I need to think of another approach.

I actually tried to force this collision by modifying `zlib` like so:
``` diff
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 7fb5be1c343..ca3b31525de 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -26,14 +26,14 @@ stdenv.mkDerivation (rec {
   '';
 
   outputs = [ "out" "dev" ]
-    ++ stdenv.lib.optional (shared && static) "static";
+    ++ stdenv.lib.optional static "static";
   setOutputFlags = false;
   outputDoc = "dev"; # single tiny man3 page
 
   configureFlags = stdenv.lib.optional shared "--shared"
                    ++ stdenv.lib.optional (static && !shared) "--static";
 
-  postInstall = stdenv.lib.optionalString (shared && static) ''
+  postInstall = stdenv.lib.optionalString static ''
     moveToOutput lib/libz.a "$static"
   ''
     # jww (2015-01-06): Sometimes this library install as a .so, even on
```
The extra `stdenv.static` did not cause a problem in this case.
