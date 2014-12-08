From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmst: update to 2014.12.05
Date: Mon, 08 Dec 2014 11:51:26 +0000
Message-ID: <5262.patch.4b74502a35b6@nixpkgs.nixlore.dev>
In-Reply-To: <5262@nixpkgs.nixlore.dev>
References: <5262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5262/commits/4b74502a35b619b385dea17280b8181bead04450
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cmst/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/cmst/default.nix b/pkgs/tools/networking/cmst/default.nix
index 52a1baa05a66..47e4a56380ca 100644
--- a/pkgs/tools/networking/cmst/default.nix
+++ b/pkgs/tools/networking/cmst/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchgit, qt5, makeWrapper, libX11 }:
 
 stdenv.mkDerivation rec {
-  name = "cmst-2014.08.23";
+  name = "cmst-2014.12.05";
   rev = "refs/tags/${name}";
   src = fetchgit {
     url = "git://github.com/andrew-bibb/cmst.git";
     inherit rev;
-    sha256 = "07g5i929jxlh6vm0ad8x33qmf2sryiichlv37x7fpn20h3xcsia0";
+    sha256 = "070rxv3kyn41ra7nnk1wbqvy6fjg38h7hrdv4dn71b201kmzd194";
   };
 
   buildInputs = [ qt5 makeWrapper ];
@@ -15,6 +15,19 @@ stdenv.mkDerivation rec {
     substituteInPlace ./cmst.pro \
       --replace "/usr/bin" "$out/bin" \
       --replace "/usr/share" "$out/usr/share"
+
+    substituteInPlace ./cmst.pri \
+      --replace "/usr/lib" "$out/lib" \
+      --replace "/usr/share" "$out/share"
+
+    substituteInPlace ./apps/cmstapp/cmstapp.pro \
+      --replace "/usr/bin" "$out/bin" \
+      --replace "/usr/share" "$out/share"
+
+    substituteInPlace ./apps/rootapp/rootapp.pro \
+      --replace "/etc" "$out/etc" \
+      --replace "/usr/share" "$out/share"
+
   '';
 
   buildPhase = ''
