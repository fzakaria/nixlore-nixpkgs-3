From: "Andrew Scott" <andj.scott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmex: v1.2.7 -> v1.3.1
Date: Sun, 08 Jan 2017 17:24:11 +0000
Message-ID: <21755.patch.38f173172535@nixpkgs.nixlore.dev>
In-Reply-To: <21755@nixpkgs.nixlore.dev>
References: <21755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21755/commits/38f1731725350d2556e4406cf5de54f23c688034
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mmex/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
index 9e02377eaa53..2981a0f7f890 100644
--- a/pkgs/applications/office/mmex/default.nix
+++ b/pkgs/applications/office/mmex/default.nix
@@ -2,7 +2,7 @@
 
 
 let
-  version = "1.2.7";
+  version = "1.3.1";
 in
   stdenv.mkDerivation {
     name = "money-manager-ex-${version}";
@@ -10,14 +10,9 @@ in
     src = fetchgit {
       url = "https://github.com/moneymanagerex/moneymanagerex.git";
       rev = "refs/tags/v${version}";
-      sha256 = "0d6jcsj3m3b9mj68vfwr7dn67dws11p0pdys3spyyiv1464vmywi";
+      sha256 = "1cmwmvlzg7r85qq23lbbmq2y91vhf9f5pblpja5ph98bsd218pc0";
     };
 
-    preConfigure = ''
-      export CFLAGS="-I`pwd`/include"
-      export CXXFLAGS="$CFLAGS"
-    '';
-
     buildInputs = [ sqlite wxGTK30 gettext ];
 
     meta = {
