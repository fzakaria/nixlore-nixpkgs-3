From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mkchromecast: add comment why tests are disabled
Date: Wed, 10 Apr 2019 21:31:38 +0000
Message-ID: <59280.patch.49077f1a7588@nixpkgs.nixlore.dev>
In-Reply-To: <59280@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280/commits/49077f1a75881d4996dfe58c043d0c5c581c7759
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mkchromecast/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
index 5462abde3eaa..21fcb2eca1cc 100644
--- a/pkgs/applications/misc/mkchromecast/default.nix
+++ b/pkgs/applications/misc/mkchromecast/default.nix
@@ -16,6 +16,7 @@ python3Packages.buildPythonApplication rec {
     pulseaudio vorbis-tools sox lame flac faac ffmpeg
   ];
 
+  # mkchromecast does not include tests.
   doCheck = false;
 
   meta = with lib; {
