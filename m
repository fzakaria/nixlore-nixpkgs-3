From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add makemkv descriptions
Date: Sun, 24 Feb 2013 10:19:28 +0000
Message-ID: <335.patch.ae35f74dbe21@nixpkgs.nixlore.dev>
In-Reply-To: <335@nixpkgs.nixlore.dev>
References: <335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335/commits/ae35f74dbe2144fbaa911499b3cecceddc421e56
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/makemkv/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index 23f08eef623e..4a1765c7e03c 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -23,7 +23,16 @@ stdenv.mkDerivation rec {
           + ":" + stdenv.gcc.gcc + "/lib64";
 
   meta = {
-    description = "software to convert blu-ray and dvd to mkv";
+    description = "convert blu-ray and dvd to mkv";
+    longDescription = ''
+      makemkv is a one-click QT application that transcodes an encrypted
+      blu-ray or DVD disc into a more portable set of mkv files, preserving
+      subtitles, chapter marks, all video and audio tracks.
+
+      Program is time-limited -- it will stop functioning after 60 days. You
+      can always download the latest version from makemkv.com that will reset the
+      expiration date.
+    ''
     license = "unfree";
     homepage = http://makemkv.com;
   };
