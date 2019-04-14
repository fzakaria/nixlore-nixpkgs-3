From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: add musicplayer.patch
Date: Sun, 14 Apr 2019 22:22:52 +0000
Message-ID: <59527.patch.ec3c7c777442@nixpkgs.nixlore.dev>
In-Reply-To: <59527@nixpkgs.nixlore.dev>
References: <59527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59527/commits/ec3c7c77744283ffce0d4bc2937941f802771a38
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows build of torcs.
---
 pkgs/games/torcs/default.nix       |  1 +
 pkgs/games/torcs/musicplayer.patch | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/games/torcs/musicplayer.patch

diff --git a/pkgs/games/torcs/default.nix b/pkgs/games/torcs/default.nix
index 7497084f8d02..94be9ed9433b 100644
--- a/pkgs/games/torcs/default.nix
+++ b/pkgs/games/torcs/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/games-team/torcs/raw/master/debian/patches/glibc-default-source.patch";
       sha256 = "0k4hgpddnhv68mdc9ics7ah8q54j60g394d7zmcmzg6l3bjd9pyp";
     })
+    ./musicplayer.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/games/torcs/musicplayer.patch b/pkgs/games/torcs/musicplayer.patch
new file mode 100644
index 000000000000..ad0354fd4204
--- /dev/null
+++ b/pkgs/games/torcs/musicplayer.patch
@@ -0,0 +1,11 @@
+--- a/src/libs/musicplayer/OpenALMusicPlayer.cpp	2019-04-15 00:11:33.924726111 +0200
++++ b/src/libs/musicplayer/OpenALMusicPlayer.cpp	2019-04-15 00:11:28.165715604 +0200
+@@ -161,7 +161,7 @@
+ {
+ 	char pcm[BUFFERSIZE];
+ 	int size = 0;
+-	const char* error = '\0';
++	const char* error = "";
+ 	
+ 	if (!stream->read(pcm, BUFFERSIZE, &size, &error)) {
+ 		GfError("OpenALMusicPlayer: Stream read error: %s\n", error);
