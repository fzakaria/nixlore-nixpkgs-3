From: "William Giokas" <1007380@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libevent: Remove python dependency
Date: Wed, 10 Jun 2015 00:11:02 +0000
Message-ID: <8257.patch.6b5a4f1491e3@nixpkgs.nixlore.dev>
In-Reply-To: <8257@nixpkgs.nixlore.dev>
References: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257/commits/6b5a4f1491e3b43474ae0dc23f157300b973f702
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it optional with libevent-rpcgen, and because rpcgen.py only works
with python2, do a check to see if it's using python2 to be safe.
---
 pkgs/development/libraries/libevent/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                 | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
index 19878a24e956..943fa179fe00 100644
--- a/pkgs/development/libraries/libevent/default.nix
+++ b/pkgs/development/libraries/libevent/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ python ] ++ stdenv.lib.optional stdenv.isCygwin findutils;
 
-  patchPhase = ''
+  patchPhase = stdenv.lib.optionalString (python != null) ''
     patchShebangs event_rpcgen.py
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8764ee5c8be5..4ec728b59c89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6796,7 +6796,8 @@ let
   libev = callPackage ../development/libraries/libev { };
 
   libevent14 = callPackage ../development/libraries/libevent/1.4.nix { };
-  libevent = callPackage ../development/libraries/libevent { };
+  libevent = callPackage ../development/libraries/libevent { python = null; };
+  libevent-rpcgen = callPackage ../development/libraries/libevent { python = pkgs.python; };
 
   libewf = callPackage ../development/libraries/libewf { };
 
