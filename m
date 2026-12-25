From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numad: enable strictDeps, structuredAttrs
Date: Fri, 25 Dec 2026 19:17:08 +0000
Message-ID: <607346.patch.81a449f89a42@nixpkgs.nixlore.dev>
In-Reply-To: <607346@nixpkgs.nixlore.dev>
References: <607346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607346/commits/81a449f89a426693b3b72590798cf6ac9f7d0900
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nu/numad/package.nix b/pkgs/by-name/nu/numad/package.nix
index 63dfe6f55999..8ed794771259 100644
--- a/pkgs/by-name/nu/numad/package.nix
+++ b/pkgs/by-name/nu/numad/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation {
     '';
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "User-level daemon that monitors NUMA topology and processes resource consumption to facilitate good NUMA resource access";
     mainProgram = "numad";
