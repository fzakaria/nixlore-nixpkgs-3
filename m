From: "Ben Buscarino" <buscari3@msu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Init jetbrains-mono at 1.0.0
Date: Sat, 18 Jan 2020 19:40:12 +0000
Message-ID: <77990.patch.a8da294c8810@nixpkgs.nixlore.dev>
In-Reply-To: <77990@nixpkgs.nixlore.dev>
References: <77990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77990/commits/a8da294c881073fafe24c6d0f34e28e870f2e364
X-GitHub-Login: bailey-busc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++++++
 pkgs/data/fonts/jetbrains-mono/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/data/fonts/jetbrains-mono/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bdeed800890f..a9581929b854 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -828,6 +828,12 @@
     githubId = 24027;
     name = "Bruno Bigras";
   };
+  bbuscarino = {
+    email = "foss@busc.dev";
+    github = "bbuscarino";
+    githubId = 2858049;
+    name = "Ben Buscarino";
+  };
   bcarrell = {
     email = "brandoncarrell@gmail.com";
     github = "bcarrell";
diff --git a/pkgs/data/fonts/jetbrains-mono/default.nix b/pkgs/data/fonts/jetbrains-mono/default.nix
new file mode 100644
index 000000000000..3ee84e5a5fc0
--- /dev/null
+++ b/pkgs/data/fonts/jetbrains-mono/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchzip }:
+
+let version = "1.0.0";
+in fetchzip {
+  name = "jetbrains-mono";
+  url = "https://download.jetbrains.com/fonts/JetBrainsMono-${version}.zip";
+  sha256 = "1znw1xihk4139bi1gacdpx5a3l3rpvhcmg3c2vwaj1g3kvhnyhnp";
+  stripRoot = false;
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/truetype
+    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A monospace typeface for developers";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bbuscarino ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ced358bb501a..9da97a0f7ad5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17477,6 +17477,8 @@ in
 
   iwona = callPackage ../data/fonts/iwona { };
 
+  jetbrains-mono = callPackage ../data/fonts/jetbrains-mono { };
+
   jost = callPackage ../data/fonts/jost { };
 
   joypixels = callPackage ../data/fonts/joypixels { };
