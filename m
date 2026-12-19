From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rssguard: add withXmpp option
Date: Sat, 19 Dec 2026 18:44:39 +0000
Message-ID: <604756.patch.139bc46c1644@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756/commits/139bc46c16440cad7df3f617c6c41db18b46292f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index e5bb3fd71e83..6e537aaf147b 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -9,11 +9,13 @@
   mpv-unwrapped,
   nix-update-script,
   qt6,
+  qxmpp,
   tzdata,
   versionCheckHook,
   wrapGAppsHook4,
   writableTmpDirAsHomeHook,
   zlib,
+  withXmpp ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     mpv-unwrapped
+  ]
+  ++ lib.optionals withXmpp [
+    qxmpp
   ];
 
   cmakeFlags = [
@@ -64,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "BUILD_XMPP_PLUGIN" withXmpp)
+    (lib.cmakeBool "USE_SYSTEM_QXMPP" true)
     (lib.cmakeBool "ENABLE_TESTING" finalAttrs.doCheck)
   ]
   ++
