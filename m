From: "Francesco Lazzarino" <flazzarino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thrift builds on darwin
Date: Thu, 09 Oct 2014 17:06:16 +0000
Message-ID: <4443.patch.b007ae3d081f@nixpkgs.nixlore.dev>
In-Reply-To: <4443@nixpkgs.nixlore.dev>
References: <4443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4443/commits/b007ae3d081f731831dc8ac84d8522b2047f74ea
X-GitHub-Login: flazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/thrift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index f8c437f2b0f1..4f2b6ec49d7c 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     description = "Library for scalable cross-language services";
     homepage = http://thrift.apache.org/;
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
   };
 }
