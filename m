From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Tigervnc - prevent a collision in the nix store with two files which the xserver provides already
Date: Mon, 21 Sep 2015 14:34:39 +0000
Message-ID: <9979.patch.3359cd27a646@nixpkgs.nixlore.dev>
In-Reply-To: <9979@nixpkgs.nixlore.dev>
References: <9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9979/commits/3359cd27a646c104c6f5c6faed6ba6af7e36fe92
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/tigervnc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
index f2c18bd7f942..8ff1470b6a51 100644
--- a/pkgs/tools/admin/tigervnc/default.nix
+++ b/pkgs/tools/admin/tigervnc/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
   postInstall = ''
     pushd unix/xserver
     make TIGERVNC_SRCDIR=`pwd`/../.. install
+    rm $out/share/man/man1/Xserver.1.gz
+    rm $out/lib/xorg/protocol.txt
   '';
 
   crossAttrs = {
