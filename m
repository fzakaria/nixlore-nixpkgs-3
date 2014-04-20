From: "wmertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Builds fine on Darwin
Date: Sun, 20 Apr 2014 13:29:11 +0000
Message-ID: <2331.patch.8f686b78c59d@nixpkgs.nixlore.dev>
In-Reply-To: <2331@nixpkgs.nixlore.dev>
References: <2331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2331/commits/8f686b78c59d97e6fa254642c34807c52b09ed50
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unrar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
index a3ab95d1ab84..bd52a70eaf24 100644
--- a/pkgs/tools/archivers/unrar/default.nix
+++ b/pkgs/tools/archivers/unrar/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation {
     description = "Utility for RAR archives";
     license = "freeware";
     maintainers = [ stdenv.lib.maintainers.emery ];
-    platforms = stdenv.lib.platforms.linux; # arbitrary
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin; # arbitrary
   };
 }
