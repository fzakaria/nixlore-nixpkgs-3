From: "Josef Kemetmueller" <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] gogs: Fix cyclic dependency on darwin
Date: Sun, 20 Nov 2016 16:08:41 +0000
Message-ID: <20576.patch.7f7b74dfed2e@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576/commits/7f7b74dfed2ede093fec5f7338319bf72c4fc3c3
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the "cycle detected in the references of" error when building
on darwin. The fix is based on the solution in issue #18131.
---
 pkgs/applications/version-management/gogs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 7d1e3710ac07..c8af3fe63f92 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -26,7 +26,9 @@ buildGoPackage rec {
 
   outputs = [ "bin" "out" "data" ];
 
-  postInstall = ''
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    install_name_tool -delete_rpath $out/lib $bin/bin/gogs
+  '' + ''
     mkdir $data
     cp -R $src/{public,templates} $data
 
