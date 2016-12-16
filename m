From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] top-level: Manually fix more fallout
Date: Fri, 16 Dec 2016 15:44:52 +0000
Message-ID: <21209.patch.e28853adf2ba@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209/commits/e28853adf2ba4c86b42c378435b3168ed998ce3d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/indices/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/indices/all-packages.nix b/pkgs/indices/all-packages.nix
index e2502d36dbfa..e91fc3aa18bb 100644
--- a/pkgs/indices/all-packages.nix
+++ b/pkgs/indices/all-packages.nix
@@ -313,7 +313,7 @@ in
 
   composableDerivation = callPackage ../../lib/composable-derivation.nix { };
 
-  platforms = import ./platforms.nix;
+  platforms = import ../top-level/platforms.nix;
 
   setJavaClassPath = makeSetupHook { } ../build-support/setup-hooks/set-java-classpath.sh;
 
