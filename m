From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cine: 1.8.8 -> 1.9.3
Date: Sat, 19 Dec 2026 22:03:07 +0000
Message-ID: <604821.patch.52e67cf5ebb0@nixpkgs.nixlore.dev>
In-Reply-To: <604821@nixpkgs.nixlore.dev>
References: <604821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604821/commits/52e67cf5ebb0f162ee8d501bd95d7176546ac559
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cine/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ci/cine/package.nix b/pkgs/by-name/ci/cine/package.nix
index aae50184937f..40dd1047f8b7 100644
--- a/pkgs/by-name/ci/cine/package.nix
+++ b/pkgs/by-name/ci/cine/package.nix
@@ -12,21 +12,23 @@
   glib,
   gtk4,
   libadwaita,
+  mpv-unwrapped,
   libGL,
   pkg-config,
   python3Packages,
+  yt-dlp,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cine";
-  version = "1.8.8";
+  version = "1.9.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "diegopvlk";
     repo = "Cine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C8gUFeNVc1UNrbEsuTrwz7prekVkUHjeZ/46/eA0CQI=";
+    hash = "sha256-fzazeCQAK3LwhZwGlY3CwXMh6iSOyxdJ9Qsd1jh9x1g=";
     fetchSubmodules = true;
   };
 
@@ -53,11 +55,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     pygobject3
     mpv
+    pillow
   ];
 
   preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-    makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]})
+      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+      makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          mpv-unwrapped
+          libGL
+        ]
+      }
+      --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
+    )
   '';
 
   meta = {
