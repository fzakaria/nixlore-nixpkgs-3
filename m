From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] syncthing: fix GOPATH checks
Date: Sun, 11 Feb 2018 08:58:28 +0000
Message-ID: <34831.patch.45f7f8bcc1af@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/45f7f8bcc1af8f6c351d7d5d9dfca256de5a1e71
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index f5e8876e2b34..e41c8ceed82d 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -14,14 +14,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ go removeReferencesTo ];
 
   buildPhase = ''
-    mkdir -p src/github.com/syncthing
-    ln -s $(pwd) src/github.com/syncthing/syncthing
-    export GOPATH=$(pwd)
-
-    # Syncthing's build.go script expects this working directory
-    cd src/github.com/syncthing/syncthing
-
-    go run build.go -no-upgrade -version v${version} build
+    # Syncthing expects that it is checked out in $GOPATH, if that variable is
+    # set.  Since this isn't true when we're fetching source, we can explicitly
+    # unset it and force Syncthing to set up a temporary one for us.
+    env GOPATH= go run build.go -no-upgrade -version v${version} build
   '';
 
   installPhase = ''
