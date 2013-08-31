From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added mirrot url for AMD microcode
Date: Sat, 31 Aug 2013 19:12:36 +0000
Message-ID: <891.patch.9dc7678852f2@nixpkgs.nixlore.dev>
In-Reply-To: <891@nixpkgs.nixlore.dev>
References: <891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/891/commits/9dc7678852f2b0c1a0f2194066c34158ffbb3aae
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/microcode/amd.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/microcode/amd.nix b/pkgs/os-specific/linux/microcode/amd.nix
index dc5959d400d1..b2dbf7078144 100644
--- a/pkgs/os-specific/linux/microcode/amd.nix
+++ b/pkgs/os-specific/linux/microcode/amd.nix
@@ -5,7 +5,13 @@ stdenv.mkDerivation rec {
   name = "amd-ucode-2012-09-10";
 
   src = fetchurl {
-    url = "http://www.amd64.org/pub/microcode/${name}.tar";
+    #url = "http://www.amd64.org/pub/microcode/${name}.tar"; # www.amd64.org is often down
+    #url="http://pkgs.fedoraproject.org/repo/pkgs/microcode_ctl/amd-ucode-2012-09-10.tar/559bc355d3799538584add80df2996f0/${name}.tar";
+
+    urls = [ "http://www.amd64.org/pub/microcode/${name}.tar"
+             "http://pkgs.fedoraproject.org/repo/pkgs/microcode_ctl/amd-ucode-2012-09-10.tar/559bc355d3799538584add80df2996f0/${name}.tar"
+           ];
+
     sha256 = "065phvhx5hx5ssdd1x2p5m1yv26ak7l5aaw6yk6h95x9mxn5r111";
   };
 
