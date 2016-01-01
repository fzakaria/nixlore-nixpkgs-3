From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomi: fix missing build dependency
Date: Fri, 01 Jan 2016 13:57:46 +0000
Message-ID: <12061.patch.a60418a7705a@nixpkgs.nixlore.dev>
In-Reply-To: <12061@nixpkgs.nixlore.dev>
References: <12061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12061/commits/a60418a7705a4a835bebbd7e8d9e133ec245ef00
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails without specifying qtquickcontrols as a build input
---
 pkgs/applications/video/bomi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/bomi/default.nix b/pkgs/applications/video/bomi/default.nix
index 36da9d320721..f1a999e5554e 100644
--- a/pkgs/applications/video/bomi/default.nix
+++ b/pkgs/applications/video/bomi/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
                   libvdpau
                   libva
                   libbluray
+                  qtquickcontrols
                 ]
                 ++ optional jackSupport jack
                 ++ optional portaudioSupport portaudio
