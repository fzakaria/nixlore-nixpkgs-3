From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/80] Replace systemd with udev for pyudev
Date: Thu, 23 May 2019 20:54:39 +0000
Message-ID: <61972.patch.705cbdb113bb@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/705cbdb113bbf5d520aa1052c1bbe91c459c625f
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 1 +
 pkgs/top-level/python-packages.nix | 2 +-
 pkgs/top-level/unix-tools.nix      | 4 +++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 748358691caf..9df6ce39b73a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14579,6 +14579,7 @@ with pkgs;
 
   musl = callPackage ../os-specific/linux/musl { };
   musl-utils = callPackage ../os-specific/linux/musl-utils { };
+  musl-locales = callPackage ../os-specific/linux/musl-locales { };
 
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c5870b529c1..345954df95a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4809,7 +4809,7 @@ in {
   pyls-mypy = callPackage ../development/python-modules/pyls-mypy {};
 
   pyudev = callPackage ../development/python-modules/pyudev {
-    inherit (pkgs) systemd;
+    inherit (pkgs) udev;
   };
 
   pynmea2 = callPackage ../development/python-modules/pynmea2 {};
diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index cf1e578aa376..ef06238d8bc7 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -99,7 +99,9 @@ let
       darwin = pkgs.darwin.shell_cmds;
     };
     locale = {
-      linux = pkgs.glibc;
+      linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.glibc
+              else if stdenv.hostPlatform.libc == "musl" then pkgs.musl-locales
+	      else pkgs.netbsd.locale;
       darwin = pkgs.netbsd.locale;
     };
     logger = {
