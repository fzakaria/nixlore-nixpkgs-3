From: "bugworm" <bugworm@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Added papirus-icon-theme
Date: Tue, 04 Jul 2017 11:23:45 +0000
Message-ID: <27115.patch.725cd30a2e44@nixpkgs.nixlore.dev>
In-Reply-To: <27115@nixpkgs.nixlore.dev>
References: <27115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27115/commits/725cd30a2e443e7a04522c298f59248238e9ee5d
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/icons/papirus-icon-theme/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/icons/papirus-icon-theme/default.nix

diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
new file mode 100644
index 000000000000..e5a90325e94f
--- /dev/null
+++ b/pkgs/data/icons/papirus-icon-theme/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+    name = "papirus-icon-theme-${version}";
+    version = "20170616";
+
+    src = fetchFromGitHub {
+        owner = "PapirusDevelopmentTeam";
+        repo = "papirus-icon-theme";
+        rev = "9be3f0f688f33d538f135b590579466946d0bf4c";
+        sha256 = "008nkmxp3f9qqljif3v9ns3a8mflzffv2mm5zgjng9pmdl5x70j4";
+    };
+
+    dontBuild = true;
+
+    installPhase = ''
+        install -dm 755 $out/share/icons
+        cp -dr --no-preserve='ownership' Papirus{,-Dark,-Light} $out/share/icons/
+        cp -dr --no-preserve='ownership' ePapirus $out/share/icons/
+        
+    '';
+
+    meta = with stdenv.lib; {
+        description = "Papirus icon theme for Linux";
+        homepage = "https://github.com/PapirusDevelopmentTeam/papirus-icon-theme";
+        license = licenses.lgpl3;
+        platforms = platforms.all;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd1bc9bf7de8..be16f59bd9cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12961,6 +12961,8 @@ with pkgs;
 
   paper-icon-theme = callPackage ../data/icons/paper-icon-theme { };
 
+  papirus-icon-theme = callPackage ../data/icons/papirus-icon-theme { };
+
   pecita = callPackage ../data/fonts/pecita {};
 
   paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix {};
