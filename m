From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] np2kai: fix build with gcc 16
Date: Sat, 19 Dec 2026 22:50:25 +0000
Message-ID: <604835.patch.f2dabd95859f@nixpkgs.nixlore.dev>
In-Reply-To: <604835@nixpkgs.nixlore.dev>
References: <604835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604835/commits/f2dabd95859f5a214e532573d4b90370dcd5afe4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: the version on master already has this fixed upstream
Assisted-by: Claude Code (claude-opus-5-5)
---
 ...4-pccore.c-Remove-excess-np2cfg-initializers.patch | 11 +++++++++++
 pkgs/by-name/np/np2kai/package.nix                    |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/np/np2kai/1004-pccore.c-Remove-excess-np2cfg-initializers.patch

diff --git a/pkgs/by-name/np/np2kai/1004-pccore.c-Remove-excess-np2cfg-initializers.patch b/pkgs/by-name/np/np2kai/1004-pccore.c-Remove-excess-np2cfg-initializers.patch
new file mode 100644
index 000000000000..f41612a8a71f
--- /dev/null
+++ b/pkgs/by-name/np/np2kai/1004-pccore.c-Remove-excess-np2cfg-initializers.patch
@@ -0,0 +1,11 @@
+--- a/pccore.c
++++ b/pccore.c
+@@ -217,8 +217,6 @@
+ #endif
+ 				100,
+ 				OEMTEXT(""),
+-				0,
+-				0,
+ 				0,
+ #if defined(SUPPORT_DEBUGSS)
+ 				0,
diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index 947addd0aa32..e1f2a7a3ff7f 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
     ./1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
     ./1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
+    # Fixed upstream on the wx_alpha branch
+    ./1004-pccore.c-Remove-excess-np2cfg-initializers.patch
   ];
 
   # - Don't require Git
