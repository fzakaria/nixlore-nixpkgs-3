From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Tigervnc - prevent a collision in the nix store - Take 2 - Add the -f switch for the rm command.
Date: Mon, 21 Sep 2015 14:34:40 +0000
Message-ID: <9979.patch.dc30a564ccf6@nixpkgs.nixlore.dev>
In-Reply-To: <9979@nixpkgs.nixlore.dev>
References: <9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9979/commits/dc30a564ccf6254442e393b1e535fc24e79f2c0c
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/tigervnc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
index 8ff1470b6a51..7988716c50b7 100644
--- a/pkgs/tools/admin/tigervnc/default.nix
+++ b/pkgs/tools/admin/tigervnc/default.nix
@@ -67,8 +67,8 @@ stdenv.mkDerivation rec {
   postInstall = ''
     pushd unix/xserver
     make TIGERVNC_SRCDIR=`pwd`/../.. install
-    rm $out/share/man/man1/Xserver.1.gz
-    rm $out/lib/xorg/protocol.txt
+    rm -f $out/share/man/man1/Xserver.1.gz
+    rm -f $out/lib/xorg/protocol.txt
   '';
 
   crossAttrs = {
