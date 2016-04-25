From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-powder-toy: 90.2.322 -> 91.3.328
Date: Mon, 25 Apr 2016 13:21:30 +0000
Message-ID: <14971.patch.a51da701890f@nixpkgs.nixlore.dev>
In-Reply-To: <14971@nixpkgs.nixlore.dev>
References: <14971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14971/commits/a51da701890fea2d41b58ec1c7142225060f6775
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix   |  4 ++--
 pkgs/games/the-powder-toy/fix-env.patch | 23 +++++++++--------------
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index f79d31c7c5c9..14f05f8f1a88 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, scons, pkgconfig, SDL, lua, fftwFloat }:
 
-let version = "90.2.322";
+let version = "91.3.328";
 in
 stdenv.mkDerivation rec {
   name = "the-powder-toy-${version}";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "simtr";
     repo = "The-Powder-Toy";
     rev = "v${version}";
-    sha256 = "1rlxnk8icymalnr3j4bgpklq1dhhs0rpsyjx97isqqcwm2ys03q3";
+    sha256 = "0krg4d2m8cnfabm5qq7wr1y53h21i49xjcggzg98xjd0972zvfrk";
   };
 
   patches = [ ./fix-env.patch ];
diff --git a/pkgs/games/the-powder-toy/fix-env.patch b/pkgs/games/the-powder-toy/fix-env.patch
index 79d2bb2a2e07..b09fd4dcbe9c 100644
--- a/pkgs/games/the-powder-toy/fix-env.patch
+++ b/pkgs/games/the-powder-toy/fix-env.patch
@@ -1,16 +1,11 @@
-diff --git a/SConscript b/SConscript
-index fd08935..4d879b2 100644
 --- a/SConscript
 +++ b/SConscript
-@@ -93,9 +93,9 @@ if msvc and platform != "Windows":
- 
- #Create SCons Environment
- if platform == "Windows" and not GetOption('msvc'):
--	env = Environment(tools = ['mingw'], ENV = {'PATH' : os.environ['PATH']})
-+	env = Environment(tools = ['mingw'], ENV = os.environ)
- else:
--	env = Environment(tools = ['default'], ENV = {'PATH' : os.environ['PATH']})
-+	env = Environment(tools = ['default'], ENV = os.environ)
- 
- #attempt to automatically find cross compiler
- if not tool and compilePlatform == "Linux" and compilePlatform != platform:
+@@ -99,7 +99,7 @@
+ elif platform == "Windows" and not GetOption('msvc'):
+ 	env = Environment(tools=['mingw'], ENV={'PATH' : os.environ['PATH']})
+ else:
+-	env = Environment(tools=['default'], ENV={'PATH' : os.environ['PATH']})
++	env = Environment(tools=['default'], ENV = os.environ)
+ 
+ #attempt to automatically find cross compiler
+ if not tool and compilePlatform == "Linux" and compilePlatform != platform:
