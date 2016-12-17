From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] universal-ctags: 2016-07-06 -> 2016-12-17
Date: Sat, 17 Dec 2016 15:04:14 +0000
Message-ID: <21235.patch.7096e2499988@nixpkgs.nixlore.dev>
In-Reply-To: <21235@nixpkgs.nixlore.dev>
References: <21235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21235/commits/7096e24999889e6be3ff36a2bdde50777dd8e149
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/universal-ctags/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 9adaa3689973..b4710cc84060 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "universal-ctags-${version}";
-  version = "2016-07-06";
+  version = "2016-12-17";
 
   src = fetchFromGitHub {
     owner = "universal-ctags";
     repo = "ctags";
-    rev = "44a325a9db23063b231f6f041af9aaf19320d9b9";
-    sha256 = "11vq901h121ckqgw52k9x7way3q38b7jd08vr1n2sjz7kxh0zdd0";
+    rev = "3093f73e81cddbea5d122dccd4fd9a6323ebbbd3";
+    sha256 = "091359v3p865d39gchpc1x5qplf1s1y4nsph344ng5x1nkx44qsi";
   };
 
   buildInputs = [ autoreconfHook pkgconfig ];
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     sed -i 's|/usr/bin/env perl|${perl}/bin/perl|' misc/optlib2c
   '';
 
+  doCheck = true;
+
+  checkFlags = "units";
+
   meta = with stdenv.lib; {
     description = "A maintained ctags implementation";
     homepage = "https://ctags.io/";
