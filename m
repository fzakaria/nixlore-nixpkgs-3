From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] androidenv: fix build-tools with new autoPatchelfHook
Date: Wed, 14 Aug 2019 12:53:50 +0000
Message-ID: <66620.patch.d2e0625d8727@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620/commits/d2e0625d8727dba683bf76e4991072ed4eea2d32
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/build-tools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
index 976ef1416275..1d64fbd1f83b 100644
--- a/pkgs/development/mobile/androidenv/build-tools.nix
+++ b/pkgs/development/mobile/androidenv/build-tools.nix
@@ -6,6 +6,8 @@ deployAndroidPackage {
     lib.optional (os == "linux") [ pkgs.glibc pkgs.zlib pkgs.ncurses5 pkgs_i686.glibc pkgs_i686.zlib pkgs_i686.ncurses5 ];
   patchInstructions = ''
     ${lib.optionalString (os == "linux") ''
+      rm -r $packageBaseDir/{i686,aarch64,mipsel,arm}-linux*
+
       addAutoPatchelfSearchPath $packageBaseDir/lib
       addAutoPatchelfSearchPath $packageBaseDir/lib64
       autoPatchelf --no-recurse $packageBaseDir/lib64
