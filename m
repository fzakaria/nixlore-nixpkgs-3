From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] digikam: fix build
Date: Thu, 21 Dec 2017 08:56:18 +0000
Message-ID: <32927.patch.c3efc3221024@nixpkgs.nixlore.dev>
In-Reply-To: <32927@nixpkgs.nixlore.dev>
References: <32927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32927/commits/c3efc3221024ae167e1fe871c9ecc1cc79cf5b18
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/digikam/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index 1e2ff00cdb2c..c955a61d3696 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -84,7 +84,8 @@ mkDerivation rec {
     qtsvg
     qtwebkit
 
-    kcalcore
+    # https://bugs.kde.org/show_bug.cgi?id=387960
+    #kcalcore
     kconfigwidgets
     kcoreaddons
     kfilemetadata
