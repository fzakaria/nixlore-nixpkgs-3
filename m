From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthbuild: 0.8.18 -> 0.8.20
Date: Fri, 18 Dec 2026 10:29:25 +0000
Message-ID: <604142.patch.eb49b68be4a9@nixpkgs.nixlore.dev>
In-Reply-To: <604142@nixpkgs.nixlore.dev>
References: <604142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604142/commits/eb49b68be4a92bb7205a0b10c16c8e929b9fb278
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earthbuild/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
index 1fda67a43022..bb0315c3c301 100644
--- a/pkgs/by-name/ea/earthbuild/package.nix
+++ b/pkgs/by-name/ea/earthbuild/package.nix
@@ -8,20 +8,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "earthbuild";
-  version = "0.8.18";
+  version = "0.8.20";
 
   src = fetchFromGitHub {
     owner = "EarthBuild";
     repo = "earthbuild";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ydi649sjAnObI4PrbdwVQifWVHyTmJsj2qqJ54rXllQ=";
+    hash = "sha256-wac99bUplPe1bfv3GiJGK+41rYYtPL8DTMeRUiUNokI=";
   };
 
-  vendorHash = "sha256-w5JnfSJ5yNtrc6IM2kCWXAJGbszpvA49rQQJ2+ynlg0=";
+  vendorHash = "sha256-/CqjHK4ssnnFTdnCncrPI4xC7nm5cchT2DVbI5roAxM=";
 
   __structuredAttrs = true;
   subPackages = [
-    "cmd/earthly"
+    "cmd/earth"
     "cmd/debugger"
   ];
 
@@ -47,9 +47,9 @@ buildGoModule (finalAttrs: {
   ];
 
   postInstall = ''
-    mv $out/bin/debugger $out/bin/earthly-debugger
-    ln -s $out/bin/earthly-debugger $out/bin/earth-debugger
-    ln -s $out/bin/earthly $out/bin/earth
+    mv $out/bin/debugger $out/bin/earth-debugger
+    ln -s $out/bin/earth-debugger $out/bin/earthly-debugger
+    ln -s $out/bin/earth $out/bin/earthly
   '';
 
   passthru = {
