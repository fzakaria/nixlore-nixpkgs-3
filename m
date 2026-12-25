From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passt: enable structuredAttrs
Date: Fri, 25 Dec 2026 19:15:21 +0000
Message-ID: <607344.patch.2d7712fb91d9@nixpkgs.nixlore.dev>
In-Reply-To: <607344@nixpkgs.nixlore.dev>
References: <607344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607344/commits/2d7712fb91d91600f3e1613b8fdad5df43ce46e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
index a79eaae5f86f..67a4d07213d3 100644
--- a/pkgs/by-name/pa/passt/package.nix
+++ b/pkgs/by-name/pa/passt/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://passt.top/passt/about/";
     description = "Plug A Simple Socket Transport";
