From: "Anton Schirg" <anton.schirg@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightworks: use portaudio 2014
Date: Mon, 15 Jan 2018 12:31:08 +0000
Message-ID: <33899.patch.e0af7de6de36@nixpkgs.nixlore.dev>
In-Reply-To: <33899@nixpkgs.nixlore.dev>
References: <33899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33899/commits/e0af7de6de36092c8bff9882079ee55e571da7d6
X-GitHub-Login: antonxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an ABI change in portaudio 2016 which caused lightworks to
fail to start
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc8d801571d..76c9bc76c1b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15875,7 +15875,9 @@ with pkgs;
     inherit (gnome3) libpeas gsettings_desktop_schemas dconf;
   };
 
-  lightworks = callPackage ../applications/video/lightworks { };
+  lightworks = callPackage ../applications/video/lightworks {
+    portaudio = portaudio2014;
+  };
 
   lingot = callPackage ../applications/audio/lingot {
     inherit (gnome2) libglade;
