From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: fix firefox-esr-153 build on darwin
Date: Wed, 23 Dec 2026 23:52:41 +0000
Message-ID: <606707.patch.d252a80c87ca@nixpkgs.nixlore.dev>
In-Reply-To: <606707@nixpkgs.nixlore.dev>
References: <606707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606707/commits/d252a80c87ca16415d7cb5e3edef5b03785fc674
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build never completes and eventually times out due to an infinite
loop in bindgen when processing ObjC typedefs with libclang 22+, which
was brought via rustc bump to llvmPackages_23 in aa0cf492b8fb.

Also, stick to macOS SDK 26.x for ESR since it gained 27.x support in
154+ only.

(cherry picked from commit e051f56f69d4012733c905a65b71ad171c3f83df)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 4a65592a600c..255c2cc864b4 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -110,6 +110,7 @@ in
   pkgsBuildBuild,
 
   # Darwin
+  apple-sdk_26,
   apple-sdk_27,
   cups,
   rsync, # used when preparing .app directory
@@ -339,6 +340,14 @@ buildStdenv.mkDerivation {
     lib.optionals (lib.versionAtLeast version "136") [ ./136-no-buildconfig.patch ]
     # Add MOZ_SYSTEM_DIR env var for native messaging host support
     ++ lib.optionals (lib.versionAtLeast version "133") [ ./133-env-var-for-system-dir.patch ]
+    ++ lib.optionals (lib.versions.major version == "153") [
+      # With libclang 22+, bindgen loops on Objective-C typedefs.
+      (fetchpatch {
+        url = "https://github.com/mozilla-firefox/firefox/commit/e6fa5bb23cbef66335ea17c6bfa87a54a255bc48.patch";
+        hash = "sha256-Bmc5aCCW3HIu87IrpKWQrEchBCFo3KbGDmesrh1OhZs=";
+        includes = [ "third_party/rust/bindgen/*" ];
+      })
+    ]
     ++
       lib.optionals (lib.versionAtLeast version "162" && lib.versionOlder apple-sdk_27.version "27.2")
         [
@@ -557,7 +566,8 @@ buildStdenv.mkDerivation {
     zip
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_27
+    # 153 fails to build with 27.x SDK: https://bugzilla.mozilla.org/show_bug.cgi?id=2046054
+    (if lib.versionAtLeast version "154" then apple-sdk_27 else apple-sdk_26)
     cups
   ]
   ++ (lib.optionals (!stdenv.hostPlatform.isDarwin) (
