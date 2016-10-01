From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] freerdp: Mark stable as broken
Date: Sat, 01 Oct 2016 22:24:07 +0000
Message-ID: <19146.patch.4c0b07ce1eb6@nixpkgs.nixlore.dev>
In-Reply-To: <19146@nixpkgs.nixlore.dev>
References: <19146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19146/commits/4c0b07ce1eb680f67cb28cf952ef14657779cf6a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: https://github.com/NixOS/nixpkgs/issues/19075 #19075
re: https://lwn.net/Vulnerabilities/702121/
re: https://lwn.net/Vulnerabilities/604034/

Other distributions seem to have switched to Unstable instead.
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
