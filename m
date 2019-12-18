From: "Ryan Orendorff" <orendorff@magneticinsight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vlc: add note about double wrapping from wrapGAppsHook
Date: Wed, 18 Dec 2019 02:41:55 +0000
Message-ID: <75851.patch.332fcbfc4cf6@nixpkgs.nixlore.dev>
In-Reply-To: <75851@nixpkgs.nixlore.dev>
References: <75851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75851/commits/332fcbfc4cf69ff75b0f69c3d550c7bb7375e7fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the double wrapping works as it solves the open file schema
issue mentioned in PR 75851, but in the future we want to prevent the
binaries in the vlc package from being wrapped by both the qtWrapperArgs and
gappsWrapperArgs.
---
 pkgs/applications/video/vlc/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 7b74c7fb9397..aed51ea939f8 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -50,7 +50,13 @@ stdenv.mkDerivation rec {
     ++ optional jackSupport libjack2
     ++ optionals chromecastSupport [ protobuf libmicrodns ];
 
-    nativeBuildInputs =
+  # TODO: Currently having both `wrapGAppsHook` and `wrapQtAppsHook` causes the
+  # binaries to be wrapped twice. However, the solution to merge the two
+  # wrappers specified in the following URL does not add all the necessary
+  # wrapping parameters. Once `wrapGAppsHook` is updated (suggested in the
+  # URL), it should be possible to prevent the double wrapping.
+  # https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-568801591
+  nativeBuildInputs =
       [ autoreconfHook perl pkgconfig removeReferencesTo wrapGAppsHook ]
       ++ optionals withQt5 [ wrapQtAppsHook ];
 
