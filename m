From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] (refactor) move postPatch around
Date: Sat, 08 Dec 2018 09:27:49 +0000
Message-ID: <51721.patch.c341c8b728ef@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/c341c8b728efd6903e7caf191d2be7bfa18df6c2
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 847212df5106..a19f30d0a327 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -17,6 +17,10 @@ let
           sha256 = "0r8fz89n3l4dfszs1980yqj0ah95430lj0y1lb7blfkwxa6c2xik";
         };
 
+        postPatch = ''
+          cd ${name}
+        '';
+
         nativeBuildInputs = [
           autoconf
           automake
@@ -30,10 +34,6 @@ let
         buildInputs = [ gawk ] ++ extraBuildInputs;
         propagatedBuildInputs = stdenv.lib.optional is_extension gawkextlib;
 
-        postPatch = ''
-          cd ${name}
-        '';
-
         setupHook = if is_extension then ./setup-hook.sh else null;
         inherit gawk;
 
