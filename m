From: "Lprndn" <lprndn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomacs: 3.4 -> 3.6.1
Date: Mon, 03 Apr 2017 09:13:45 +0000
Message-ID: <24589.patch.c27461eb3e95@nixpkgs.nixlore.dev>
In-Reply-To: <24589@nixpkgs.nixlore.dev>
References: <24589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24589/commits/c27461eb3e9537956f14fbe67c438a719a831fb5
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nomacs/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
index 0f0e0984a873..c8d2ed1136a9 100644
--- a/pkgs/applications/graphics/nomacs/default.nix
+++ b/pkgs/applications/graphics/nomacs/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchFromGitHub
+, fetchurl
 , cmake
 , makeWrapper
 , pkgconfig
@@ -18,12 +18,10 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3.4";
-  src = fetchFromGitHub {
-    owner = "nomacs";
-    repo = "nomacs";
-    rev = "3.4";
-    sha256 = "1l7q85dsiss0ix25niybj27zx1ssd439mwj449rxixa351cg1r2z";
+  version = "3.6.1";
+  src = fetchurl {
+    url = "https://github.com/nomacs/nomacs/archive/${version}.tar.gz";
+    sha256 = "0s3hm3vv1cqcbg554akbvfzvbm5vbd060jma0b6dqpqsqp58kch9";
   };
 
   name = "nomacs-${version}";
