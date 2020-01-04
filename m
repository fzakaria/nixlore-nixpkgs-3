From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: fix configure phase for Aarch32
Date: Sat, 04 Jan 2020 17:03:59 +0000
Message-ID: <76922.c570801616@nixpkgs.nixlore.dev>
In-Reply-To: <76922@nixpkgs.nixlore.dev>
References: <76922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76922#issuecomment-570801616
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why cross is broken. I turned off the warnings to test the changes in this PR.

Without:
```
configuring
configure flags: --prefix=/nix/store/zppci259jsdmxcykcjd588xbqbbpr4lh-perl-5.30.1-armv7l-unknown-linux-gnueabihf -Dlibpth=\"\" -Dglibpth=\"\" -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Duseshrplib -Dlocincpth=/nix/store/ljqcrxsnxsfrjsr4bpjv3slf7fikr331-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev/include -Dloclibpth=/nix/store/997npdhdli1hwf58mp5dfxmq40rzkynx-glibc-2
.27-armv7l-unknown-linux-gnueabihf/lib -Dusethreads -Dldflags=\"-lm -lrt\" --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf --target=armv7l-unknown-linux-gnueabihf
ERROR: Unknown argument l
builder for '/nix/store/y49ycwnj69xbin1xs0bawim24y7z2j04-perl-5.30.1-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 255
```
And with this PR, the build succeeds.

Hacks to disable warnings
```diff
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 98e579cb7a6..c80b85e05a0 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -49,20 +49,25 @@ callPackage ./common.nix { inherit stdenv; } {
       ++ stdenv.lib.optional stdenv.hostPlatform.isMusl "pie";
 
     NIX_CFLAGS_COMPILE =
-      if !stdenv.hostPlatform.isMusl
-        # TODO: This (returning a string or `null`, instead of a list) is to
-        #       not trigger a mass rebuild due to the introduction of the
-        #       musl-specific flags below.
-        #       At next change to non-musl glibc builds, remove this `then`
-        #       and the above condition, instead keeping only the `else` below.
-        then (if withGd then gdCflags else null)
-        else
-          (builtins.concatLists [
-            (stdenv.lib.optionals withGd gdCflags)
-            # Fix -Werror build failure when building glibc with musl with GCC >= 8, see:
-            # https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-544307798
-            (stdenv.lib.optional stdenv.hostPlatform.isMusl "-Wno-error=attribute-alias")
-          ]);
+      let flags =
+        (builtins.concatLists [
+          (stdenv.lib.optionals withGd gdCflags)
+          # Fix -Werror build failure when building glibc with musl with GCC >= 8, see:
+          # https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-544307798
+          (stdenv.lib.optional stdenv.hostPlatform.isMusl "-Wno-error=attribute-alias")
+          (stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isAarch32) [
+            # Ignore https://github.com/cirosantilli/linux-kernel-module-cheat/issues/97 -- new warning as of GCC 9.2.0
+            "-Wno-missing-attributes"
+            # Ignore https://sourceware.org/bugzilla/show_bug.cgi?id=23442 -- new warning as of GCC >= 8, fixed in glibc 2.28
+            "-Wno-array-bounds"
+          ])
+        ]);
+      # TODO: This (returning a string or `null`, instead of a list) is to
+      #       not trigger a mass rebuild due to the introduction of the
+      #       musl-specific flags.
+      #       At next change to non-musl glibc builds, remove this `if`
+      #       and the above let, instead keeping only the `concatLists` above.
+      in if (flags == [] && !stdenv.hostPlatform.isMusl) then null else flags;
 
     # When building glibc from bootstrap-tools, we need libgcc_s at RPATH for
     # any program we run, because the gcc will have been placed at a new
```
