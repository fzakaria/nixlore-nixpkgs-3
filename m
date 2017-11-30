From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dropbox: install xkeyboardconfig for input
Date: Thu, 30 Nov 2017 12:43:13 +0000
Message-ID: <32201.patch.97f0859e3479@nixpkgs.nixlore.dev>
In-Reply-To: <32201@nixpkgs.nixlore.dev>
References: <32201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32201/commits/97f0859e3479f5a6f892fd439759d5b08c0af041
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt applications running in an FHS env need to have xkeyboardconfig installed for
keyboard input.

Resolves: #31741
(cherry picked from commit 18cc8d482dab52e7833c69e83f484e4b14218a1a)
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index d15b1d545b44..e60fd82ff016 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -34,7 +34,7 @@ buildFHSUserEnv {
 
   targetPkgs = pkgs: with pkgs; with xlibs; [
     libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
-    libXxf86vm libxcb
+    libXxf86vm libxcb xkeyboardconfig
     curl dbus fontconfig freetype gcc glib gnutar libxml2 libxslt zlib
   ];
 
