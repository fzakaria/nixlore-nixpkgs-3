From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rmount fixups
Date: Thu, 25 Apr 2019 10:46:49 +0000
Message-ID: <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
In-Reply-To: <60204@nixpkgs.nixlore.dev>
References: <60204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60204/commits/08e00e63956d7f98e02dd4d78815063dacf1a432
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  5 ----
 pkgs/tools/filesystems/rmount/default.nix | 28 ++++++++++-------------
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 14 insertions(+), 21 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b122e2306a17..4e9bdebe43f6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2673,11 +2673,6 @@
     github = "lejonet";
     name = "Daniel Kuehn";
   };
-  luis = {
-      email = "luis.nixos@gmail.com";
-      github = "Luis-Hebendanz";
-      name = "Luis Hebendanz";
-  };
   leo60228 = {
     email = "iakornfeld@gmail.com";
     github = "leo60228";
diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
index a30e1e3b853d..cdc90097653f 100644
--- a/pkgs/tools/filesystems/rmount/default.nix
+++ b/pkgs/tools/filesystems/rmount/default.nix
@@ -4,33 +4,29 @@ stdenv.mkDerivation rec {
 
   pname   = "rmount";
   version = "1.0.1";
-  name    = "rmount-${version}";
 
   src = fetchFromGitHub rec {
     rev = "v${version}";
-    owner="Luis-Hebendanz";
-    repo="rmount";
+    owner = "Luis-Hebendanz";
+    repo = "rmount";
     sha256 = "1wjmfvbsq3126z51f2ivj85cjmkrzdm2acqsiyqs57qga2g6w5p9";
   };
 
   buildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1
-    cp ${src}/rmount.man $out/share/man/man1/rmount.1
-    cp ${src}/rmount.bash $out/bin/rmount
-    cp ${src}/config.json $out/share/config.json
-    chmod +x $out/bin/rmount
+    install -D ${src}/rmount.man  $out/share/man/man1/rmount.1
+    install -D ${src}/rmount.bash $out/bin/rmount
+    install -D ${src}/config.json $out/share/config.json
 
     wrapProgram $out/bin/rmount --prefix PATH : ${stdenv.lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
   '';
 
-  meta = {
-      homepage = "https://github.com/Luis-Hebendanz/rmount";
-      description = "Remote mount utility which parses a json file";
-      license = stdenv.lib.licenses.mit;
-      maintainers = [ stdenv.lib.maintainers.luis ];
-      platforms = stdenv.lib.platforms.linux;
-    };
+  meta = with stdenv.lib; {
+    homepage = https://github.com/Luis-Hebendanz/rmount;
+    description = "Remote mount utility which parses a json file";
+    license = licenses.mit;
+    maintainers = [ maintainers.luis ];
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c39fafb320e7..8e876e17b41f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23280,6 +23280,8 @@ in
 
   ricty = callPackage ../data/fonts/ricty { };
 
+  rmount = callPackage ../tools/filesystems/rmount {};
+
   rss-glx = callPackage ../misc/screensavers/rss-glx { };
 
   run-scaled = callPackage ../tools/X11/run-scaled { };
