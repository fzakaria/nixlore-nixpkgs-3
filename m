From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apery: enable __structuredAttrs
Date: Wed, 16 Dec 2026 19:27:21 +0000
Message-ID: <603374.patch.1847d9e2ee44@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/1847d9e2ee4411780ff31acb28ec9ae4be437561
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apery/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index a301ee1f014f..50df1030fa71 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -9,6 +9,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apery";
   version = "2.1.0-unstable-2024-06-23";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     name = "source";
