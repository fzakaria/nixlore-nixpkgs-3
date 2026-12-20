From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: disable updater and usageinfo modules
Date: Sun, 20 Dec 2026 05:46:26 +0000
Message-ID: <604947.patch.de8b97dba361@nixpkgs.nixlore.dev>
In-Reply-To: <604947@nixpkgs.nixlore.dev>
References: <604947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604947/commits/de8b97dba361a6bf31ed67dbfd90eb21afee5f95
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns off the update checker / prompt because it can't update itself
when installed via Nix. Turns off the usage info module, restoring
Audacity 3 behaviour.

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/au/audacity/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index e9b36a550d68..7cb31f0c0e4e 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -119,10 +119,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "AU4_BUILD_MODE" "release")
+    # Do not generate or send an analytics UUID.
+    (lib.cmakeBool "AU_BUILD_USAGEINFO_MODULE" false)
     (lib.cmakeFeature "EXTDEPS_OVERRIDE_ALL" "SYSTEM")
     (lib.cmakeBool "MUSE_COMPILE_USE_CCACHE" false)
     (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
+    # Updates are handled by Nix, not the in-app updater.
+    (lib.cmakeBool "MUSE_MODULE_UPDATE" false)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
