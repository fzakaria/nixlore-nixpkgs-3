From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] sequoia-wot: enable __structuredAttrs
Date: Sat, 05 Dec 2026 22:12:42 +0000
Message-ID: <598119.patch.00f69c56ea1e@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/00f69c56ea1ea37d7ce5862d310201a3d51f5cbe
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 4b2b3a05607d..7947d7594f2f 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-KZvFVrPa0VV6b6HDrRBIXVg6L7upFvAx3kOIZrwKHNg=";
 
+  __structuredAttrs = true;
+
   cargoPatches = [
     # Add a Cargo feature for the OpenSSL backend
     # https://gitlab.com/sequoia-pgp/sequoia-wot/-/merge_requests/158
