From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] gettext: Fix circular dependency on acl
Date: Sat, 28 Oct 2017 00:07:36 +0000
Message-ID: <30882.patch.8f87ac36b8f5@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/8f87ac36b8f576dba2409ef7812451a2cbd14396
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix                | 6 +++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 9c3024ce25fb..0a9c65d2cf3a 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, hostPlatform, fetchurl, libiconv, xz }:
+{ stdenv, lib, buildPackages, hostPlatform, fetchurl, libiconv, xz, acl}:
 
 stdenv.mkDerivation rec {
   name = "gettext-${version}";
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   LDFLAGS = if stdenv.isSunOS then "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec" else "";
 
   configureFlags = [ "--disable-csharp" "--with-xz" ]
+     ++ lib.optional (acl == null) "--disable-acl"
      # avoid retaining reference to CF during stdenv bootstrap
      ++ lib.optionals stdenv.isDarwin [
             "gt_cv_func_CFPreferencesCopyAppValue=no"
@@ -46,7 +47,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xz xz.bin ];
   # HACK, see #10874 (and 14664)
-  buildInputs = stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
+  buildInputs =
+    stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
+    #++ stdenv.lib.optional (stdenv.isLinux) attr;
 
   setupHook = ./gettext-setup-hook.sh;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8db76d6f77e9..0a494c86f6f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8234,7 +8234,8 @@ with pkgs;
 
   accountsservice = callPackage ../development/libraries/accountsservice { };
 
-  acl = callPackage ../development/libraries/acl { };
+  # There is a circular dependency between acl and gettext
+  acl = callPackage ../development/libraries/acl { gettext = gettext-boot; };
 
   activemq = callPackage ../development/libraries/apache-activemq { };
 
@@ -8788,6 +8789,9 @@ with pkgs;
 
   gettext = callPackage ../development/libraries/gettext { };
 
+  # There is a circular dependency between acl and gettext
+  gettext-boot = callPackage ../development/libraries/gettext { acl = null; };
+
   gflags = callPackage ../development/libraries/gflags { };
 
   gf2x = callPackage ../development/libraries/gf2x {};
