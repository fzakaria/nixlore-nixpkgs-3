From: "Neil Mayhew" <neiljhmayhew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardlink: Fix Mac build error
Date: Sun, 20 Mar 2016 16:07:19 +0000
Message-ID: <14082.patch.0fd813b299b0@nixpkgs.nixlore.dev>
In-Reply-To: <14082@nixpkgs.nixlore.dev>
References: <14082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14082/commits/0fd813b299b0e5c19b4f6fea31a441f672351768
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use $CC instead of hardcoded gcc which isn't used on Mac
---
 pkgs/tools/system/hardlink/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/hardlink/default.nix b/pkgs/tools/system/hardlink/default.nix
index 6ae92b685cc9..08b955b564a8 100644
--- a/pkgs/tools/system/hardlink/default.nix
+++ b/pkgs/tools/system/hardlink/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man1
-    gcc -O2 hardlink.c -o $out/bin/hardlink
+    $CC -O2 hardlink.c -o $out/bin/hardlink
     mv hardlink.1 $out/share/man/man1/hardlink.1
   '';
 
