From: "Lennart Kats" <lclkats@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Node.js to 0.10.28
Date: Fri, 09 May 2014 13:49:11 +0000
Message-ID: <2588.patch.3e3e9daafe4b@nixpkgs.nixlore.dev>
In-Reply-To: <2588@nixpkgs.nixlore.dev>
References: <2588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2588/commits/3e3e9daafe4b2affebe50bdb7889dbb3cb83b300
X-GitHub-Login: lennartcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 44a7890e21fe..4b79a500b1f0 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -6,7 +6,7 @@ let
     ln -sv /usr/sbin/dtrace $out/bin
   '';
 
-  version = "0.10.26";
+  version = "0.10.28";
 
   # !!! Should we also do shared libuv?
   deps = {
@@ -30,7 +30,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.gz";
-    sha256 = "1ahx9cf2irp8injh826sk417wd528awi4l1mh7vxg7k8yak4wppg";
+    sha256 = "043pc6sb3y2b0aiakmmjvzvafgki7wly0id0v1p8y80g3r2cdpdb";
   };
 
   configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps);
