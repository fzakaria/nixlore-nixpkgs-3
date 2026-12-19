From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rssguard: disable update check
Date: Sat, 19 Dec 2026 18:44:40 +0000
Message-ID: <604756.patch.d27bb7842841@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756/commits/d27bb7842841323c0d4c7e18597742d0c047a7c5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 915eaff1f578..84452be93b2a 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "IS_DEVBUILD" false)
+    (lib.cmakeBool "NO_UPDATE_CHECK" true)
     (lib.cmakeBool "ENABLE_ICU" true)
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
