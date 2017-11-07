From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ac: adapt to nixpkgs conventions
Date: Tue, 07 Nov 2017 01:17:15 +0000
Message-ID: <31342.patch.a2ff400f54fb@nixpkgs.nixlore.dev>
In-Reply-To: <31342@nixpkgs.nixlore.dev>
References: <31342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31342/commits/a2ff400f54fb7f5342a4f92a3e4c4099b18e1d4b
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ac/default.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/ac/default.nix b/pkgs/tools/system/ac/default.nix
index 8fb98c3f81d6..24de9ccd0b48 100644
--- a/pkgs/tools/system/ac/default.nix
+++ b/pkgs/tools/system/ac/default.nix
@@ -1,16 +1,25 @@
-{ stdenv, fetchgit, ats }:
+{ stdenv, fetchFromGitHub, ats }:
 
 stdenv.mkDerivation rec {
   name = "ac-0.1.2";
-  src = fetchgit {
-    url = "https://github.com/vmchale/fastcat";
+
+  src = fetchFromGitHub {
+    owner = "vmchale";
+    repo = "fastcat";
     rev = "5031c47631ea5a31d4eb8a584c8226a698453125";
-    sha256 = "d2757a58a29c721f65a9677f803d5f51aa2b099fd0b2ab61f97a3a65dd01fce8";
+    sha256 = "1s7w07fnafksz5hspcnhkw4jpajibwyq0zv7m5jiywlwl9c7lxfj";
   };
-  outputs = [ "out" ];
+
+  buildInputs = [ ats ];
+
   installPhase = ''
-    PATH=$ats/bin:$PATH
-    atscc src/ac.dats -o $out -O3
+    mkdir -p $out/bin
+    atscc src/ac.dats -o $out/bin/ac -O3
   '';
-  inherit ats;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/vmchale/fastcat;
+    license = licenses.bsd3;
+    maintainers = [];
+  };
 }
