From: "Hugo Geoffroy" <h.geoffroy@eden-3d.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow mpv to use youtube-dl provided at runtime
Date: Tue, 19 May 2020 05:51:55 +0000
Message-ID: <88136.patch.e9c380bc1fe8@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136/commits/e9c380bc1fe894877479d090d9d836b7c704455d
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change the `mpv` wrapper to allow it to use a `youtube-dl` script provided in the user's `PATH`. This is necessary because `youtube-dl` is changing very frequently, and the version in `nixpkgs` does not always work.
---
 pkgs/applications/video/mpv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 50b67f455581..fa80fc228f74 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -186,7 +186,7 @@ in stdenv.mkDerivation rec {
   wrapperFlags =
     ''--prefix PATH : "${luaEnv}/bin" \''
   + optionalString youtubeSupport ''
-      --prefix PATH : "${youtube-dl}/bin" \
+      --suffix PATH : "${youtube-dl}/bin" \
   '' + optionalString vapoursynthSupport ''
       --prefix PYTHONPATH : "${vapoursynth}/lib/${python3.libPrefix}/site-packages:$PYTHONPATH"
   '';
