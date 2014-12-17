From: "Siarhei Zirukin" <ftrvxmtrx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: fix destination path in sources; add myself as a maintainer
Date: Wed, 17 Dec 2014 22:39:23 +0000
Message-ID: <5375.patch.2c8ff5fdb7a8@nixpkgs.nixlore.dev>
In-Reply-To: <5375@nixpkgs.nixlore.dev>
References: <5375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5375/commits/2c8ff5fdb7a84f62def3f183e64172b33b48fad7
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/plan9port/builder.sh  | 9 ++++++---
 pkgs/tools/system/plan9port/default.nix | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/plan9port/builder.sh b/pkgs/tools/system/plan9port/builder.sh
index 1bd40aca07b1..2131a5bad868 100644
--- a/pkgs/tools/system/plan9port/builder.sh
+++ b/pkgs/tools/system/plan9port/builder.sh
@@ -1,4 +1,3 @@
-set -e
 source $stdenv/setup
 
 tar xvfz $src
@@ -13,8 +12,12 @@ for p in $patches; do
   patch -p1 < $p
 done
 
-./INSTALL -r $out/plan9
-
 export PLAN9=$out/plan9
 mkdir -p $PLAN9
+
+for f in `grep -l -r /usr/local/plan9`; do
+  sed "s,/usr/local/plan9,${PLAN9},g" -i $f
+done
+
+./INSTALL -r $PLAN9
 cp -R * $PLAN9
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 76087f553d67..709f83d3cbe9 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     homepage = "http://swtch.com/plan9port/";
     description = "Plan 9 from User Space";
     license = licenses.lpl-102;
+    maintainers = [ stdenv.lib.maintainers.ftrvxmtrx ];
     platforms = platforms.unix;
   };
 
