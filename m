From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] bosun: Update to 20141119233013
Date: Thu, 20 Nov 2014 15:07:08 +0000
Message-ID: <5064.patch.3f19d5d68307@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064/commits/3f19d5d683077bbbf7ae1812fb8c47bd829c687d
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/bosun/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/bosun/default.nix b/pkgs/servers/monitoring/bosun/default.nix
index 5b1fe0cd806d..a0b4a75f8639 100644
--- a/pkgs/servers/monitoring/bosun/default.nix
+++ b/pkgs/servers/monitoring/bosun/default.nix
@@ -7,10 +7,11 @@ let
   };
 
 in stdenv.mkDerivation rec {
-  name = "bosun-20141114233454";
+  name = "bosun-${version}";
+  version = "20141119233013";
   src = fetchurl {
-    url = https://github.com/bosun-monitor/bosun/archive/20141114233453.tar.gz;
-    sha256 = "0sd4gqfclasdw3z5j67lh2i7gyxyshgakpi9bj0mb3jz3lvcz4wb";
+    url = "https://github.com/bosun-monitor/bosun/archive/${version}.tar.gz";
+    sha256 = "0l16g073ixk42g3jz1r0lhmvssc0k8s1vnr9pvgxs897rzpdjjm1";
   };
   buildInputs = [ go ];
 
@@ -18,7 +19,7 @@ in stdenv.mkDerivation rec {
 
   buildPhase = ''
     mkdir -p src/github.com/bosun-monitor
-    mv bosun-20141114233453 src/github.com/bosun-monitor/bosun
+    mv bosun-${version} src/github.com/bosun-monitor/bosun
 
     mkdir -p src/github.com/rakyll
     ln -s ${go-fs} src/github.com/rakyll/statik
