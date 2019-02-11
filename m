From: "Zach" <zach.coyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bvi: enable on darwin
Date: Mon, 11 Feb 2019 22:20:15 +0000
Message-ID: <55586.patch.46055b5a233f@nixpkgs.nixlore.dev>
In-Reply-To: <55586@nixpkgs.nixlore.dev>
References: <55586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55586/commits/46055b5a233f2d5d7cefc399b8f0a922b0c64720
X-GitHub-Login: zachcoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/bvi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/bvi/default.nix b/pkgs/applications/editors/bvi/default.nix
index f3f44f769a99..f5e14ff1e096 100644
--- a/pkgs/applications/editors/bvi/default.nix
+++ b/pkgs/applications/editors/bvi/default.nix
@@ -16,6 +16,6 @@ stdenv.mkDerivation rec {
     homepage = http://bvi.sourceforge.net/download.html;
     license = licenses.gpl2;
     maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 }
