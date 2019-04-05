From: "Brayden Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 04:00:44 +0000
Message-ID: <58993.patch.5f5dc7ee69c1@nixpkgs.nixlore.dev>
In-Reply-To: <58993@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993/commits/5f5dc7ee69c1ed7b72c038b20791d44ffdb4e464
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 332495adfce2..518ff4a6a322 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -1,4 +1,4 @@
-{ config, stdenv, fetchurl, fetchFromGitHub, makeWrapper
+{ config, stdenv, fetchpatch, fetchurl, fetchFromGitHub, makeWrapper
 , docutils, perl, pkgconfig, python3, which, ffmpeg_4
 , freefont_ttf, freetype, libass, libpthreadstubs, mujs
 , nv-codec-headers, lua, libuchardet, libiconv ? null, darwin
@@ -105,6 +105,22 @@ in stdenv.mkDerivation rec {
     sha256 = "138921kx8g6qprim558xin09xximjhsj9ss8b71ifg2m6kclym8m";
   };
 
+  # Upstream currently relies on the system having a "C.UTF-8" locale for
+  # libarchive, which NixOS does not have. This causes issues with at least
+  # playback from zip files. There is currently a pull request open (6438) that
+  # solves this, but upstream hasn't really moved yet, so let's use it until a
+  # fixed release is out.
+  #
+  # Further reading:
+  # https://github.com/mpv-player/mpv/commit/1e70e82baa9193f6f027338b0fab0f5078971fbe
+  # https://github.com/mpv-player/mpv/issues/5759
+  # https://github.com/mpv-player/mpv/issues/6488
+  # https://github.com/mpv-player/mpv/pull/6438
+  patches = optional archiveSupport (fetchpatch {
+    url = "https://github.com/mpv-player/mpv/commit/4b2f25822a70d82afe48aeb9e2c68ccd7aa8c86c.patch";
+    sha256 = "07q2v3pgnr3wgcvzib11jr1c65l13m194m9x5mmd913gs7qv7zgv";
+  });
+
   postPatch = ''
     patchShebangs ./TOOLS/
   '';
