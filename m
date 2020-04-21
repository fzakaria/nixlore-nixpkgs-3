From: "peelz" <LouisTakePILLz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-v4l2sink: fix v4l2device_close segfault
Date: Tue, 21 Apr 2020 15:51:48 +0000
Message-ID: <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
In-Reply-To: <85690@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690/commits/f2211de99ebd4c568e848649ef70bf5548d8ba6a
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/v4l2sink.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
index 515cc001ee91..97eae68b6e72 100644
--- a/pkgs/applications/video/obs-studio/v4l2sink.nix
+++ b/pkgs/applications/video/obs-studio/v4l2sink.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , qtbase
 , obs-studio
@@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qtbase obs-studio ];
 
+  patches = [
+    # Fixes the segfault when stopping the plugin
+    (fetchpatch {
+      url = "https://github.com/CatxFish/obs-v4l2sink/commit/6604f01796d1b84a95714730ea51a6b8ac0e450b.diff";
+      sha256 = "0crcvw02dj0aqy7hnhizjdsnhiw03zmg6cbdkasxz2mrrbyc3s88";
+    })
+  ];
+
   cmakeFlags = with lib; [
     "-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"
   ];
