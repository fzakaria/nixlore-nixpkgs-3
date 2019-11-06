From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fix adoptopenjdk-hotspot-bin-8 build
Date: Wed, 06 Nov 2019 23:05:41 +0000
Message-ID: <72950.patch.c3ff4ead7677@nixpkgs.nixlore.dev>
In-Reply-To: <72950@nixpkgs.nixlore.dev>
References: <72950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72950/commits/c3ff4ead7677149db3b0c5c9f62f1578003e399d
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
index 03857627952d..065348314f91 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
@@ -29,7 +29,7 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
     rm -rf $out/Home/man/ja*
 
     # for backward compatibility
-    ln -s $out/Contents/Home $out/jre
+    [ ! -d "$out/Contents/Home/jre" ] && ln -s $out/Contents/Home $out/jre
 
     ln -s $out/Contents/Home/* $out/
 
