From: "Pascal Hertleif" <killercup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plexamp: fix icon
Date: Thu, 16 Apr 2020 21:30:06 +0000
Message-ID: <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
In-Reply-To: <85408@nixpkgs.nixlore.dev>
References: <85408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85408/commits/f80df2f157e0d199de3dc21046620fab999d175e
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Andrew Fontaine <andrew@afontaine.ca>
---
 pkgs/applications/audio/plexamp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index baa1f741ca84..caa703f59ce4 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -24,7 +24,7 @@ in appimageTools.wrapType2 {
     ln -s $out/bin/${name} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
     install -m 444 -D ${appimageContents}/plexamp.png \
-      $out/plexamp.png
+      $out/share/icons/hicolor/512x512/apps/plexamp.png
     substituteInPlace $out/share/applications/plexamp.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
