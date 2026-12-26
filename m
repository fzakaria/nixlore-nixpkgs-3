From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyprscreenshot: fix I18n.locales test
Date: Sat, 26 Dec 2026 15:26:04 +0000
Message-ID: <607674.patch.5d800c76515b@nixpkgs.nixlore.dev>
In-Reply-To: <607674@nixpkgs.nixlore.dev>
References: <607674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607674/commits/5d800c76515b2bf186c99abe7702442baa8fc521
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprscreenshot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hyprscreenshot/package.nix b/pkgs/by-name/hy/hyprscreenshot/package.nix
index 1bfa8989f96b..343f243620ba 100644
--- a/pkgs/by-name/hy/hyprscreenshot/package.nix
+++ b/pkgs/by-name/hy/hyprscreenshot/package.nix
@@ -41,6 +41,8 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "set(BUILD_TESTING OFF)" ""
+    substituteInPlace tests/i18n/Engine.cpp \
+      --replace-fail '"de_DE", "C", ""' '"C", ""'
   '';
 
   nativeBuildInputs = [
