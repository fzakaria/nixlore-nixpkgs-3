From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] maloader: bump, add deps
Date: Thu, 22 Mar 2018 02:55:06 +0000
Message-ID: <37606.patch.ce299ee030a9@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/ce299ee030a95b2a937cf5e3842803099e2cf7c5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/maloader/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/maloader/default.nix b/pkgs/os-specific/darwin/maloader/default.nix
index 69d807cdf461..5add27bab864 100644
--- a/pkgs/os-specific/darwin/maloader/default.nix
+++ b/pkgs/os-specific/darwin/maloader/default.nix
@@ -1,12 +1,13 @@
-{ stdenv, fetchgit, opencflite }:
+{ stdenv, fetchFromGitHub, opencflite, libuuid, zlib }:
 
 stdenv.mkDerivation {
-  name = "maloader-0git";
+  name = "maloader-2017-05-27";
 
-  src = fetchgit {
-    url = "git://github.com/shinh/maloader.git";
-    rev = "5f220393e0b7b9ad0cf1aba0e89df2b42a1f0442";
-    sha256 = "0dd1pn07x1y8pyn5wz8qcl1c1xwghyya4d060m3y9vx5dhv9xmzw";
+  src = fetchFromGitHub {
+    owner = "shinh";
+    repo = "maloader";
+    rev = "bdff0a61952c13d88a474986cabce2304e6b8e61";
+    sha256 = "0axvm9h2n0q81z811njxmjbx4j8q971aik2ip74fdq8b61g95hqz";
   };
 
   postPatch = ''
@@ -16,8 +17,12 @@ stdenv.mkDerivation {
       ld-mac.cc
   '';
 
+  buildInputs = [ libuuid zlib ];
+
   buildFlags = [ "USE_LIBCXX=1" "release" ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+
   installPhase = ''
     install -vD libmac.so "$out/lib/libmac.so"
 
