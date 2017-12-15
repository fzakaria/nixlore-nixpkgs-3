From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: fix IOError
Date: Fri, 15 Dec 2017 23:19:56 +0000
Message-ID: <32726.patch.fcaad41f4aad@nixpkgs.nixlore.dev>
In-Reply-To: <32726@nixpkgs.nixlore.dev>
References: <32726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32726/commits/fcaad41f4aadcebb3b8a374f1be4af19022411e2
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes uncaught exception that terminated dropbox:
IOError: zipimport: can not open file
~/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/python-packages-27.zip
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 64d42835df27..ba72bac44bf6 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -36,7 +36,7 @@ buildFHSUserEnv {
     libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
     libXxf86vm libxcb xkeyboardconfig
     curl dbus firefox-bin fontconfig freetype gcc glib gnutar libxml2 libxslt
-    procps zlib
+    procps unzip zip zlib
   ];
 
   extraInstallCommands = ''
