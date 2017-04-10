From: "pajowu" <git@ca.pajowu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] browserpass: change naming scheme
Date: Mon, 10 Apr 2017 18:10:51 +0000
Message-ID: <24803.patch.11913f2ce13d@nixpkgs.nixlore.dev>
In-Reply-To: <24803@nixpkgs.nixlore.dev>
References: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803/commits/11913f2ce13d887485c72e6c34dcec613f56fdb4
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/browserpass/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 85678145b824..6f3ae87c24d8 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -2,15 +2,16 @@
 { stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
 
 buildGoPackage rec {
-  name = "browserpass-unstable-${version}";
-  version = "HEAD";
-  rev = "HEAD";
+  name = "browserpass-${version}";
+  version = "2017-04-11";
+  rev = "e0fe250ed8fd061125746f5d99a1f9a678d21004";
 
   goPackagePath = "github.com/dannyvankooten/browserpass";
 
   src = fetchgit {
     inherit rev;
     url = "https://github.com/dannyvankooten/browserpass";
+    sha256 = "0khwlh5agdd2mm2yzklg8r2h084n8j7jbjjxsiaj67zm8zz6b39c";
   };
 
   postInstall = ''
