From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] jhc: 32 bit builds are broken in "vector"
Date: Thu, 18 Aug 2016 15:15:03 +0000
Message-ID: <17825.patch.0777d26038ac@nixpkgs.nixlore.dev>
In-Reply-To: <17825@nixpkgs.nixlore.dev>
References: <17825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17825/commits/0777d26038ac8c9c2031690b6169edd88102adcd
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/40060997/nixlog/1/raw
---
 pkgs/development/compilers/jhc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/jhc/default.nix b/pkgs/development/compilers/jhc/default.nix
index 213447bb7ec4..fa8a8c04b823 100644
--- a/pkgs/development/compilers/jhc/default.nix
+++ b/pkgs/development/compilers/jhc/default.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation rec {
     description = "Whole-program, globally optimizing Haskell compiler";
     homepage = "http://repetae.net/computer/jhc/";
     license = stdenv.lib.licenses.bsd3;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers;
-      [ aforemny peti thoughtpolice ];
+    platforms = ["x86_64-linux"]; # 32 bit builds are broken
+    maintainers = with stdenv.lib.maintainers; [ aforemny thoughtpolice ];
   };
 }
