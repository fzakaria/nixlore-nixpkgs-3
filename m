From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] sequoia-wot: enable __structuredAttrs
Date: Sat, 05 Dec 2026 22:12:44 +0000
Message-ID: <598119.patch.ec9eb843884f@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/ec9eb843884ff63cc56dd070511d8453189c6f77
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 472b4c148dfe..891007d557a1 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-KZvFVrPa0VV6b6HDrRBIXVg6L7upFvAx3kOIZrwKHNg=";
 
+  __structuredAttrs = true;
+
   cargoPatches = [
     # Add a Cargo feature for the OpenSSL backend
     # https://gitlab.com/sequoia-pgp/sequoia-wot/-/merge_requests/158
