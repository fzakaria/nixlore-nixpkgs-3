From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f5_6: set __structuredAttrs, strictDeps
Date: Tue, 29 Dec 2026 23:00:39 +0000
Message-ID: <609192.patch.706cb963725e@nixpkgs.nixlore.dev>
In-Reply-To: <609192@nixpkgs.nixlore.dev>
References: <609192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609192/commits/706cb963725e4225f207219656891936b274bef6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f5/f5_6/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/f5/f5_6/package.nix b/pkgs/by-name/f5/f5_6/package.nix
index 0976af7b6815..1ee5af2c3b8e 100644
--- a/pkgs/by-name/f5/f5_6/package.nix
+++ b/pkgs/by-name/f5/f5_6/package.nix
@@ -13,6 +13,9 @@ stdenvNoCC.mkDerivation {
   pname = "f5_6";
   version = "${majorVersion}.${minorVersion}";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://dotcolon.net/files/fonts/f5_6_${majorVersion}${minorVersion}.zip";
     hash = "sha256-FeCU+mzR0iO5tixI72XUnhvpGj+WRfKyT3mhBtud3uE=";
