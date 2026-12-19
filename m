From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rssguard: disable update check
Date: Sat, 19 Dec 2026 18:44:40 +0000
Message-ID: <604756.patch.13ca26886ea3@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756/commits/13ca26886ea3d757c558af1ca6a357d862fc55f4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 6e537aaf147b..d2e000afbee0 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "IS_DEVBUILD" false)
+    (lib.cmakeBool "NO_UPDATE_CHECK" true)
     (lib.cmakeBool "ENABLE_ICU" true)
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
