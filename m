From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] freerdp: Mark stable as broken
Date: Sun, 09 Oct 2016 00:47:26 +0000
Message-ID: <19374.patch.e452ef563d38@nixpkgs.nixlore.dev>
In-Reply-To: <19374@nixpkgs.nixlore.dev>
References: <19374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19374/commits/e452ef563d38839f5aa4d8fba029375c76778df8
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: https://github.com/NixOS/nixpkgs/issues/19075 #19075
re: https://lwn.net/Vulnerabilities/702121/
re: https://lwn.net/Vulnerabilities/604034/

Other distributions seem to have switched to Unstable instead.

(cherry picked from commit 4c0b07ce1eb680f67cb28cf952ef14657779cf6a)
---
 pkgs/applications/networking/remote/freerdp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index cf1a8552b25e..05ec51d66814 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -62,5 +62,6 @@ stdenv.mkDerivation rec {
 
     license = stdenv.lib.licenses.free;
     platforms = stdenv.lib.platforms.linux;
+    broken = true;
   };
 }
