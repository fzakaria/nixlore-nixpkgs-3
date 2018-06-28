From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] libcCross: Use correct libSystem
Date: Thu, 28 Jun 2018 12:11:03 +0000
Message-ID: <42725.patch.fe0847115adc@nixpkgs.nixlore.dev>
In-Reply-To: <42725@nixpkgs.nixlore.dev>
References: <42725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42725/commits/fe0847115adc7159dc46364f3ce84a8bbd0bf586
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5acd59d2767..937497258a71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9288,7 +9288,7 @@ with pkgs;
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
     else if targetPlatform.useiOSPrebuilt then targetPackages.darwin.iosSdkPkgs.libraries
-    else if name == "libSystem" then darwin.xcode
+    else if name == "libSystem" then targetPackages.darwin.xcode
     else throw "Unknown libc";
 
   libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
