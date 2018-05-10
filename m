From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add kdewebkit
Date: Thu, 10 May 2018 19:58:31 +0000
Message-ID: <40300.patch.5d1bedee1e7d@nixpkgs.nixlore.dev>
In-Reply-To: <40300@nixpkgs.nixlore.dev>
References: <40300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40300/commits/5d1bedee1e7d1f4d29cf5711b25448933c906e81
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a necessary dependency for KMyMoney
---
 .../libraries/kde-frameworks/default.nix         |  1 +
 .../libraries/kde-frameworks/kdewebkit.nix       | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/kde-frameworks/kdewebkit.nix

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index f54139836b1d..89972b0505eb 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -179,6 +179,7 @@ let
     # PORTING AIDS
       kdelibs4support = callPackage ./kdelibs4support {};
       khtml = callPackage ./khtml.nix {};
+      kdewebkit = callPackage ./kdewebkit.nix {};
       kjs = callPackage ./kjs.nix {};
       kjsembed = callPackage ./kjsembed.nix {};
       kmediaplayer = callPackage ./kmediaplayer.nix {};
diff --git a/pkgs/development/libraries/kde-frameworks/kdewebkit.nix b/pkgs/development/libraries/kde-frameworks/kdewebkit.nix
new file mode 100644
index 000000000000..51f5a4e95d3f
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/kdewebkit.nix
@@ -0,0 +1,16 @@
+{
+  mkDerivation, lib,
+  extra-cmake-modules,
+  qtwebkit, plasma-framework, qtbase, kparts
+}:
+
+mkDerivation {
+  name = "kdewebkit";
+  meta = {
+    maintainers = [ lib.maintainers.exi ];
+    broken = builtins.compareVersions qtbase.version "5.7.0" < 0;
+  };
+  nativeBuildInputs = [ extra-cmake-modules kparts plasma-framework ];
+  propagatedBuildInputs = [ qtwebkit ];
+  outputs = [ "out" "dev" ];
+}
