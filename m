From: "arconix" <arconix@mailinator.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpuminer-multi: disable on 686-linux
Date: Sat, 06 Aug 2016 13:13:42 +0000
Message-ID: <17558.patch.0c298f6ab76f@nixpkgs.nixlore.dev>
In-Reply-To: <17558@nixpkgs.nixlore.dev>
References: <17558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17558/commits/0c298f6ab76fff0710b9d11a02a3a3f34c1f7ece
X-GitHub-Login: arconix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream bug lucasjones/cpuminer-multi#27
---
 pkgs/tools/misc/cpuminer-multi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cpuminer-multi/default.nix b/pkgs/tools/misc/cpuminer-multi/default.nix
index 9c8a54b5545c..f35da52081bc 100644
--- a/pkgs/tools/misc/cpuminer-multi/default.nix
+++ b/pkgs/tools/misc/cpuminer-multi/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/wolf9466/cpuminer-multi;
     license = licenses.gpl2;
     maintainers = [ maintainers.ehmry ];
-    platforms = platforms.linux;
+    # does not build on i686 https://github.com/lucasjones/cpuminer-multi/issues/27
+    platforms = [ "x86_64-linux" ]; 
   };
 }
