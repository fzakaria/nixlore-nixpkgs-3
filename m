From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide nixos/pkgs: abort -> throw
Date: Sun, 26 Aug 2018 00:40:13 +0000
Message-ID: <45637.patch.49105db71a40@nixpkgs.nixlore.dev>
In-Reply-To: <45637@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637/commits/49105db71a401f283d23dc3581de68e63053b451
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix                   | 4 ++--
 nixos/modules/services/mail/rspamd.nix                  | 2 +-
 pkgs/development/compilers/oraclejdk/jdk10-linux.nix    | 4 ++--
 pkgs/development/go-modules/generic/default.nix         | 2 +-
 pkgs/development/tools/build-managers/cmake/default.nix | 2 +-
 pkgs/games/steam/runtime-wrapped.nix                    | 2 +-
 pkgs/stdenv/adapters.nix                                | 2 +-
 pkgs/stdenv/generic/make-derivation.nix                 | 2 +-
 pkgs/stdenv/linux/default.nix                           | 4 ++--
 pkgs/top-level/make-tarball.nix                         | 2 +-
 pkgs/top-level/release-lib.nix                          | 2 +-
 11 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 426e1666a814..5aa9c573d60d 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -35,7 +35,7 @@ let
 
       name = mkOption {
         type = types.str;
-        apply = x: assert (builtins.stringLength x < 32 || abort "Username '${x}' is longer than 31 characters which is not allowed!"); x;
+        apply = x: assert (builtins.stringLength x < 32 || throw "Username '${x}' is longer than 31 characters which is not allowed!"); x;
         description = ''
           The name of the user account. If undefined, the name of the
           attribute set will be used.
@@ -92,7 +92,7 @@ let
 
       group = mkOption {
         type = types.str;
-        apply = x: assert (builtins.stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"); x;
+        apply = x: assert (builtins.stringLength x < 32 || throw "Group name '${x}' is longer than 31 characters which is not allowed!"); x;
         default = "nogroup";
         description = "The user's primary group.";
       };
diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index b3dae60c2c7e..586f129acda4 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -121,7 +121,7 @@ let
     else if (head list) == e then start
     else (indexOf default (start + (length (listenStreams (head list).socket))) (tail list) e);
 
-  systemdSocket = indexOf (abort "Socket not found") 0 allSockets;
+  systemdSocket = indexOf (throw "Socket not found") 0 allSockets;
 
   isUnixSocket = socket: hasPrefix "/" (if (isString socket) then socket else socket.socket);
   isPort = hasPrefix "*:";
diff --git a/pkgs/development/compilers/oraclejdk/jdk10-linux.nix b/pkgs/development/compilers/oraclejdk/jdk10-linux.nix
index de063500b709..7d3c183ceb04 100644
--- a/pkgs/development/compilers/oraclejdk/jdk10-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk10-linux.nix
@@ -42,7 +42,7 @@ let result = stdenv.mkDerivation rec {
   name = if packageType == "JDK"       then "oraclejdk-${version}"
     else if packageType == "JRE"       then "oraclejre-${version}"
     else if packageType == "ServerJRE" then "oracleserverjre-${version}"
-    else abort "unknown package Type ${packageType}";
+    else throw "unknown package Type ${packageType}";
 
   src =
     if packageType == "JDK" then
@@ -63,7 +63,7 @@ let result = stdenv.mkDerivation rec {
         url = "${downloadUrlBase}/sjre10-downloads-4417025.html";
         sha256 = "0hbcb4c6ncy0sbz02gyygyqcwkz0xpv4fwrx4sripia6vph9592c";
       }
-    else abort "unknown package Type ${packageType}";
+    else throw "unknown package Type ${packageType}";
 
   nativeBuildInputs = [ file ];
 
diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 9b6f80e0f837..460b37a51c2b 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -64,7 +64,7 @@ let
         fetchFromGitHub {
           inherit (goDep.fetch) owner repo rev sha256;
         }
-      else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
+      else throw "Unrecognized package fetch type: ${goDep.fetch.type}";
     };
 
   importGodeps = { depsFile }:
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 81a1dd23f2e0..61708a78eb78 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -31,7 +31,7 @@ with (
     };
 
   }.${majorVersion}
-    or (abort ''Unsupported configuration for cmake: majorVersion = "${majorVersion}";'')
+    or (throw ''Unsupported configuration for cmake: majorVersion = "${majorVersion}";'')
 );
 
 let
diff --git a/pkgs/games/steam/runtime-wrapped.nix b/pkgs/games/steam/runtime-wrapped.nix
index a0ed5aaf210c..bbd81aefbd48 100644
--- a/pkgs/games/steam/runtime-wrapped.nix
+++ b/pkgs/games/steam/runtime-wrapped.nix
@@ -20,7 +20,7 @@ let
 
   gnuArch = if steamArch == "amd64" then "x86_64-linux-gnu"
             else if steamArch == "i386" then "i386-linux-gnu"
-            else abort "Unsupported architecture";
+            else throw "Unsupported architecture";
 
   libs = [ "lib/${gnuArch}" "lib" "usr/lib/${gnuArch}" "usr/lib" ];
   bins = [ "bin" "usr/bin" ];
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 7d5277292738..30bbb983d9e6 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -142,7 +142,7 @@ rec {
 
           validate = arg:
             if licensePred license then arg
-            else abort ''
+            else throw ''
               while building ${drv}:
               license `${builtins.toString license}' does not pass the predicate.
             '';
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 560aa72eb392..c05711bb48f5 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -102,7 +102,7 @@ rec {
       # hardeningDisable additionally supports "all".
       erroneousHardeningFlags = lib.subtractLists supportedHardeningFlags (hardeningEnable ++ lib.remove "all" hardeningDisable);
     in if builtins.length erroneousHardeningFlags != 0
-    then abort ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
+    then throw ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
       inherit erroneousHardeningFlags hardeningDisable hardeningEnable supportedHardeningFlags;
     })
     else let
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index c7fc2ebac35b..716984a3327a 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -26,9 +26,9 @@
     };
   };
   archLookupTable = table.${localSystem.libc}
-    or (abort "unsupported libc for the pure Linux stdenv");
+    or (throw "unsupported libc for the pure Linux stdenv");
   files = archLookupTable.${localSystem.system}
-    or (abort "unsupported platform for the pure Linux stdenv");
+    or (throw "unsupported platform for the pure Linux stdenv");
   in files
 }:
 
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index f7f128547bae..2f86a7060f6d 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -40,7 +40,7 @@ releaseTools.sourceTarball rec {
     opts=(--option build-users-group "")
     nix-store --init
 
-    echo 'abort "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
+    echo 'throw "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
 
     # Make sure that Nixpkgs does not use <nixpkgs>.
     badFiles=$(find pkgs -type f -name '*.nix' -print | xargs grep -l '^[^#]*<nixpkgs\/' || true)
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 623c9d9cb000..b15a707f82c5 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -34,7 +34,7 @@ rec {
     else if system == "i686-freebsd" then pkgs_i686_freebsd
     else if system == "i686-cygwin" then pkgs_i686_cygwin
     else if system == "x86_64-cygwin" then pkgs_x86_64_cygwin
-    else abort "unsupported system type: ${system}";
+    else throw "unsupported system type: ${system}";
 
   pkgs_x86_64_linux = allPackages { system = "x86_64-linux"; };
   pkgs_i686_linux = allPackages { system = "i686-linux"; };
