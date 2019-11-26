From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/73] fix: more patches
Date: Tue, 26 Nov 2019 03:10:26 +0000
Message-ID: <74242.patch.478656baec64@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/478656baec647be14d4ac9b911cf6be488ff7db9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/muffin/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index 05cb6b0cf11b..8d250b78ebac 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -19,12 +19,16 @@ stdenv.mkDerivation rec {
   https://bugs.gentoo.org/698736 - Muffin is a mutter fork, so patch _should_ apply  */
 
   patches = [
-    #(fetchpatch {
+    #(fetchpatch { # superseeded by egl.patch
     #  url = "https://698736.bugs.gentoo.org/attachment.cgi?id=594588";
     #  sha256 = "f042267b05bec579da0697e4906048af928093a9b3cddc937c63defde627f2d5";
     #})
     ./egl.patch
     ./disable-docs.patch
+    (fetchpatch { # https://github.com/linuxmint/muffin/issues/535#issuecomment-536917143
+      url = "https://src.fedoraproject.org/rpms/muffin/blob/master/f/0001-fix-warnings-when-compiling.patch";
+      sha256 = "c70bbcb02959bbc9ca7fab1ac506bafe82ebc8c83f635c43d53fb427cd04a3c7";
+    })
   ];
 
   buildInputs = [ cinnamon-desktop glib gobjectIntrospection gtk3 gnome3.zenity gnome-doc-utils intltool json-glib libinput libstartup_notification libxkbcommon libXtst pkgconfig udev xorg.xkeyboardconfig xorg.libxkbfile ];
