From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcanberra: drop gtk2 code
Date: Mon, 14 Dec 2026 21:30:58 +0000
Message-ID: <602503.patch.aae236dc4a4f@nixpkgs.nixlore.dev>
In-Reply-To: <602503@nixpkgs.nixlore.dev>
References: <602503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602503/commits/aae236dc4a4f7e998fb462b65d55dfedb089a484
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/551245 this shouldn't
work anymore anyway.
---
 pkgs/by-name/li/libcanberra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index be61ce195ae8..8cc550652824 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru = lib.optionalAttrs (gtkSupport != null) {
-    gtkModule = if gtkSupport == "gtk2" then "/lib/gtk-2.0" else "/lib/gtk-3.0/";
+    gtkModule = "/lib/gtk-3.0/";
   };
 
   meta = {
