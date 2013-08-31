From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Cleanup
Date: Sat, 31 Aug 2013 19:12:38 +0000
Message-ID: <891.patch.94804a2747a0@nixpkgs.nixlore.dev>
In-Reply-To: <891@nixpkgs.nixlore.dev>
References: <891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/891/commits/94804a2747a025a6be81fd44f412ec5406652d86
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/microcode/amd.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/microcode/amd.nix b/pkgs/os-specific/linux/microcode/amd.nix
index b2dbf7078144..d54f93a7bd1c 100644
--- a/pkgs/os-specific/linux/microcode/amd.nix
+++ b/pkgs/os-specific/linux/microcode/amd.nix
@@ -5,13 +5,10 @@ stdenv.mkDerivation rec {
   name = "amd-ucode-2012-09-10";
 
   src = fetchurl {
-    #url = "http://www.amd64.org/pub/microcode/${name}.tar"; # www.amd64.org is often down
-    #url="http://pkgs.fedoraproject.org/repo/pkgs/microcode_ctl/amd-ucode-2012-09-10.tar/559bc355d3799538584add80df2996f0/${name}.tar";
-
-    urls = [ "http://www.amd64.org/pub/microcode/${name}.tar"
-             "http://pkgs.fedoraproject.org/repo/pkgs/microcode_ctl/amd-ucode-2012-09-10.tar/559bc355d3799538584add80df2996f0/${name}.tar"
-           ];
-
+    urls =
+      [ "http://www.amd64.org/pub/microcode/${name}.tar"
+        "http://pkgs.fedoraproject.org/repo/pkgs/microcode_ctl/${name}.tar/559bc355d3799538584add80df2996f0/${name}.tar"
+      ];
     sha256 = "065phvhx5hx5ssdd1x2p5m1yv26ak7l5aaw6yk6h95x9mxn5r111";
   };
 
