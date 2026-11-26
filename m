From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] mangayomi: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:35 +0000
Message-ID: <593662.patch.5eeac6c0209e@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/5eeac6c0209e1dd5b941c82c9b4b618d0325bb5c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144135.lbpmVCD3zUktwZEKFGvX859FBB3K-xnpCeTqwgrupDg@z>

---
 pkgs/by-name/ma/mangayomi/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index f6c0a43dcae4..34bd27b37f03 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -163,9 +163,12 @@ flutter347.buildFlutterApplication {
       --replace-fail 'fread(magic, 1, 2, f);' '(void)fread(magic, 1, 2, f);'
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/mangayomi/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/mangayomi/lib"
+  ];
 
   passthru = {
     inherit rustDep;
