From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Make the build more pure by explicitly setting the build username/host
Date: Sun, 11 Feb 2018 08:58:34 +0000
Message-ID: <34831.patch.ca5678f49efb@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/ca5678f49efb05ec765bbb6ceb52acbce4d07d72
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index bd13202ee534..33ff0b0bbd65 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -22,7 +22,7 @@ let
         # Syncthing expects that it is checked out in $GOPATH, if that variable is
         # set.  Since this isn't true when we're fetching source, we can explicitly
         # unset it and force Syncthing to set up a temporary one for us.
-        env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
+        env GOPATH= BUILD_USER=nix BUILD_HOST=nix go run build.go -no-upgrade -version v${version} build ${target}
       '';
 
       inherit installPhase;
