From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Restrict build to linux platforms.
Date: Thu, 19 Oct 2017 07:32:41 +0000
Message-ID: <30571.patch.aadc9b3eed26@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571/commits/aadc9b3eed26db6cdb1831a4048b31dc4d8a6d56
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/modex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
index 556450a4eab4..e5e375ec8230 100644
--- a/pkgs/development/tools/analysis/modex/default.nix
+++ b/pkgs/development/tools/analysis/modex/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Mechanical extraction of verification models from implementation level C code for spin";
-    platforms = stdenv.lib.platforms.all;
+    platforms = stdenv.lib.platforms.linux;
     license = {
       fullName = "Educational, notice must be maintained, non-monetizable";
       location = "tarball extracted $sourceRoot/modex.c";
