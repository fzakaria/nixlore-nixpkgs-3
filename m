From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rssguard: enable XMPP plugin
Date: Sat, 19 Dec 2026 18:44:39 +0000
Message-ID: <604756.patch.6d291ff05a08@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756/commits/6d291ff05a0879cd1e31c906869a6944aec07b43
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index e5bb3fd71e83..915eaff1f578 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -9,6 +9,7 @@
   mpv-unwrapped,
   nix-update-script,
   qt6,
+  qxmpp,
   tzdata,
   versionCheckHook,
   wrapGAppsHook4,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     mpv-unwrapped
+    qxmpp
   ];
 
   cmakeFlags = [
@@ -64,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "BUILD_XMPP_PLUGIN" stdenv.hostPlatform.isLinux)
+    (lib.cmakeBool "USE_SYSTEM_QXMPP" true)
     (lib.cmakeBool "ENABLE_TESTING" finalAttrs.doCheck)
   ]
   ++
