From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use optionalAttrs
Date: Sun, 11 Nov 2018 18:33:04 +0000
Message-ID: <50245.patch.869997ad6ee2@nixpkgs.nixlore.dev>
In-Reply-To: <50245@nixpkgs.nixlore.dev>
References: <50245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50245/commits/869997ad6ee2fa14cbe0309438f738864b01a772
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/2.7/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 7be3e7c0d307..dd4c325e4685 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -179,9 +179,8 @@ let
   };
 
   # Python 2.7 needs this
-  crossCompileEnv = if stdenv.hostPlatform != stdenv.buildPlatform
-                    then { _PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config; }
-		    else { };
+  crossCompileEnv = stdenv.lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform)
+                      { _PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config; };
 
   # Build the basic Python interpreter without modules that have
   # external dependencies.
