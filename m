From: "CrazedProgrammer" <crazedprogrammer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compsize: 2018-04-07 -> 1.3
Date: Sun, 05 May 2019 10:29:54 +0000
Message-ID: <60979.patch.baf2d552e849@nixpkgs.nixlore.dev>
In-Reply-To: <60979@nixpkgs.nixlore.dev>
References: <60979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60979/commits/baf2d552e8497efd04b0b32951dd1692a234a83f
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/compsize/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/compsize/default.nix b/pkgs/os-specific/linux/compsize/default.nix
index a18011836f97..0f24b1a18e9b 100644
--- a/pkgs/os-specific/linux/compsize/default.nix
+++ b/pkgs/os-specific/linux/compsize/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, btrfs-progs }:
 
 stdenv.mkDerivation rec {
-  name = "compsize-${version}";
-  version = "2018-04-07";
+  pname = "compsize";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "kilobyte";
     repo = "compsize";
-    rev = "903f772e37fc0ac6d6cf94ddbc98c691763c1e62";
-    sha256 = "0jps8n0xsdh4mcww5q29rzysbv50iq6rmihxrf99lzgrw0sw5m7k";
+    rev = "v${version}";
+    sha256 = "1c69whla844nwis30jxbj00zkpiw3ccndhkmzjii8av5358mjn43";
   };
 
   buildInputs = [ btrfs-progs ];
