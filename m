From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: 0.21.0 -> 0.21.2
Date: Tue, 26 Dec 2017 19:41:29 +0000
Message-ID: <33083.patch.320848bea815@nixpkgs.nixlore.dev>
In-Reply-To: <33083@nixpkgs.nixlore.dev>
References: <33083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33083/commits/320848bea8151470622c0ec330cdc2ecdfc363b8
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ponylang/ponyc/issues/2448
---
 pkgs/development/compilers/ponyc/default.nix  |  4 +--
 .../compilers/ponyc/disable-tests.patch       | 27 ++++++++++++-------
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index af9057e2cf39..e65c8438ed72 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation ( rec {
   name = "ponyc-${version}";
-  version = "0.21.0";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = "ponyc";
     rev = version;
-    sha256 = "0kpnmgxhha22nhl2bmch47cpr0d9h5718h3w9h7qqwd994xcfk9z";
+    sha256 = "0gdkm1mihn266km3q5ma7nhvjpzwdzmy39cxb7kkz8aal2nmvwri";
   };
 
   buildInputs = [ llvm makeWrapper which ];
diff --git a/pkgs/development/compilers/ponyc/disable-tests.patch b/pkgs/development/compilers/ponyc/disable-tests.patch
index d15561721e22..6266a98c501c 100644
--- a/pkgs/development/compilers/ponyc/disable-tests.patch
+++ b/pkgs/development/compilers/ponyc/disable-tests.patch
@@ -1,19 +1,28 @@
 diff --git a/packages/net/_test.pony b/packages/net/_test.pony
-index baf29e7..b63f368 100644
+index baf29e7c7..ae6ce6702 100644
 --- a/packages/net/_test.pony
 +++ b/packages/net/_test.pony
-@@ -5,9 +5,6 @@ actor Main is TestList
-   new make() => None
+@@ -6,13 +6,12 @@ actor Main is TestList
  
    fun tag tests(test: PonyTest) =>
--    ifdef not osx then
+     ifdef not osx then
 -      test(_TestBroadcast)
--    end
-     test(_TestTCPWritev)
-     test(_TestTCPExpect)
-     test(_TestTCPMute)
++      test(_TestTCPWritev)
++      test(_TestTCPExpect)
++      test(_TestTCPMute)
++      test(_TestTCPUnmute)
+     end
+-    test(_TestTCPWritev)
+-    test(_TestTCPExpect)
+-    test(_TestTCPMute)
+-    test(_TestTCPUnmute)
+-    ifdef not windows then
++    ifdef linux then
+       test(_TestTCPThrottle)
+     end
+ 
 diff --git a/packages/net/http/_test.pony b/packages/net/http/_test.pony
-index e55d5a7..40a4cb6 100644
+index e55d5a789..40a4cb618 100644
 --- a/packages/net/http/_test.pony
 +++ b/packages/net/http/_test.pony
 @@ -29,8 +29,6 @@ actor Main is TestList
