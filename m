From: "sterfield" <sterfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sickrage: init at v2018.07.21-1
Date: Thu, 06 Sep 2018 21:46:36 +0000
Message-ID: <46214.patch.d7a32c3ae05c@nixpkgs.nixlore.dev>
In-Reply-To: <46214@nixpkgs.nixlore.dev>
References: <46214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46214/commits/d7a32c3ae05c7f2d3d615af371feaadd96f42911
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sickrage/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/servers/sickrage/default.nix

diff --git a/pkgs/servers/sickrage/default.nix b/pkgs/servers/sickrage/default.nix
new file mode 100644
index 000000000000..73c05d550ca5
--- /dev/null
+++ b/pkgs/servers/sickrage/default.nix
@@ -0,0 +1,21 @@
+{stdenv, fetchurl, pkgs, ...}:
+    stdenv.mkDerivation rec {
+        version = "v2018.07.21-1";
+        name = "sickrage-${version}";
+        src = fetchurl {
+            url = "https://github.com/SickRage/SickRage/archive/${version}.tar.gz";
+            sha256 = "0dc9502853e0f004a9643bbe81527d3a9cfc6a6aa92a87e49d43fa10d21e89e5";
+        };
+        buildInputs = with pkgs; [python27];
+        installPhase = ''
+            mkdir $out
+            cp -R * $out
+        '';
+        meta = {
+            description = "Automatic Video Library Manager for TV Shows";
+            longDescription = "It watches for new episodes of your favorite shows, and when they are posted it does its magic.";
+            homepage = "https://sickrage.github.io/";
+            licence = stdenv.lib.licenses.gpl3;
+            maintainers = "sterfield@gmail.com";
+        };
+    }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abf914f87103..accd29884270 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1264,6 +1264,8 @@ with pkgs;
 
   emby = callPackage ../servers/emby { };
 
+  sickrage = callPackage ../servers/sickrage {};
+
   enca = callPackage ../tools/text/enca { };
 
   ent = callPackage ../tools/misc/ent { };
