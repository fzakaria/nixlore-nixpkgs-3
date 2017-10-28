From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] getopt: Enable cross-compilation
Date: Sat, 28 Oct 2017 00:07:37 +0000
Message-ID: <30882.patch.66b56e8bdc2b@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/66b56e8bdc2be253bd07bfea88360c2a418502f2
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/getopt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/getopt/default.nix b/pkgs/tools/misc/getopt/default.nix
index 8221bec6ccab..6939ad4b1e77 100644
--- a/pkgs/tools/misc/getopt/default.nix
+++ b/pkgs/tools/misc/getopt/default.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation {
     sha256 = "1arvjfzw6p310zbgv629w5hkyslrj44imf3r3s2r4ry2jfcks221";
   };
   preBuild = ''
-    export buildFlags=CC="$CC" # for darwin
+    # for darwin
+    export buildFlags="CC=${stdenv.cc.targetPrefix}cc"
   '';
 
   meta = {
