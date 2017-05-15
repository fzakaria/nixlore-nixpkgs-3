From: "Marc Nickert" <marcnnn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cvc4: 1.5pre-smtcomp2016 -> 1.5pre-20170514
Date: Mon, 15 May 2017 18:06:27 +0000
Message-ID: <25808.patch.3c474e42bd33@nixpkgs.nixlore.dev>
In-Reply-To: <25808@nixpkgs.nixlore.dev>
References: <25808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25808/commits/3c474e42bd337c6c2ec8dcde6c0b4285920f8dc5
X-GitHub-Login: marcnnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cvc4/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index 91ee4e418995..dfebe6ed9387 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -2,11 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "cvc4-${version}";
-  version = "1.5pre-smtcomp2016";
+  version = "1.5pre-20170514";
+
 
   src = fetchurl {
-    url = "http://cvc4.cs.nyu.edu/builds/src/cvc4-${version}.tar.gz";
-    sha256 = "15wz0plfc9q8acrwq1ljgsgqmh8pyz5alzv5xpchvv9w76lvj2zf";
+    url = http://cvc4.cs.stanford.edu/downloads/builds/src/unstable/latest-unstable.tar.gz;
+    sha256 = "0d56q7llx78f5mbhx6n4qhbq8c1pjl9a5azx823q7zyj70rmrwlq";
   };
 
   buildInputs = [ gmp cln pkgconfig readline swig libantlr3c boost jdk autoreconfHook python2 ];
