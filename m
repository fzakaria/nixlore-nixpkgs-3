From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: 1.1.17 -> 1.1.18
Date: Tue, 31 Oct 2017 20:52:53 +0000
Message-ID: <31057.patch.399020d2f557@nixpkgs.nixlore.dev>
In-Reply-To: <31057@nixpkgs.nixlore.dev>
References: <31057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31057/commits/399020d2f557f056b9cdcaff3905d5e06d7820f9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use this as an opportunity to remove
empty patches array.
---
 pkgs/os-specific/linux/musl/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index c51b8b26c809..aaef5315b0f0 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name    = "musl-${version}";
-  version = "1.1.17";
+  version = "1.1.18";
 
   src = fetchurl {
     url    = "http://www.musl-libc.org/releases/${name}.tar.gz";
-    sha256 = "0r0lyp2w6v2bvm8h1si7w3p2qx037szl14qnxm5p00568z3m3an8";
+    sha256 = "0651lnj5spckqjf83nz116s8qhhydgqdy3rkl4icbh5f05fyw5yh";
   };
 
   enableParallelBuilding = true;
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
     "CFLAGS=-fstack-protector-strong"
   ];
 
-  patches = [];
-
   dontDisableStatic = true;
 
   meta = {
