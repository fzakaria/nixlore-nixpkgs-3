From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fx_cast_bridge: 0.0.3 -> 0.0.4
Date: Mon, 18 Mar 2019 19:52:46 +0000
Message-ID: <57876.patch.2488f6a4a5e2@nixpkgs.nixlore.dev>
In-Reply-To: <57876@nixpkgs.nixlore.dev>
References: <57876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57876/commits/2488f6a4a5e23db1a59d90b275f30717878eaafd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hensm/fx_cast/releases/tag/v0.0.4
(cherry picked from commit c8e255962e89795f50268e1e370fdba31f759994)
---
 pkgs/tools/misc/fx_cast/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/fx_cast/default.nix b/pkgs/tools/misc/fx_cast/default.nix
index 78567da5b9bb..ff533e7f7237 100644
--- a/pkgs/tools/misc/fx_cast/default.nix
+++ b/pkgs/tools/misc/fx_cast/default.nix
@@ -2,18 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "fx_cast_bridge";
-  version = "0.0.3";
+  version = "0.0.4";
 
   src = fetchurl {
      url = "https://github.com/hensm/fx_cast/releases/download/v${version}/fx_cast_bridge-${version}-x64.deb";
-     sha256 = "0wqm0spmffn31yd23ych6fjxhzfxhj92379h0qdjh2xr3as4yh4n";
+     sha256 = "1p6d8idbaaqr80vxrmmyfcr5nwb0sk5vwrmizflg39p5zasmmhy2";
   };
 
   nativeBuildInputs = [ dpkg ];
 
   unpackPhase = ''
     runHook preUnpack
-    dpkg-deb -x $src ./
+    dpkg-deb -xv $src ./
     runHook postUnpack
   '';
 
@@ -21,18 +21,18 @@ stdenv.mkDerivation rec {
   dontPatchELF = true;
 
   installPhase = ''
-    install -DT {opt/fx_cast,$out/bin}/bridge
+    install -DT {opt/fx_cast,$out/bin}/fx_cast_bridge
     install -DT {usr,$out}/lib/mozilla/native-messaging-hosts/fx_cast_bridge.json
 
     substituteInPlace $out/lib/mozilla/native-messaging-hosts/fx_cast_bridge.json \
-      --replace /opt/fx_cast/bridge $out/bin/bridge
+      --replace {opt/fx_cast,$out/bin}/fx_cast_bridge
   '';
 
   # See now-cli/default.nix
   dontStrip = true;
   preFixup = let
     libPath = stdenv.lib.makeLibraryPath [stdenv.cc.cc];
-    bin = "$out/bin/bridge";
+    bin = "$out/bin/fx_cast_bridge";
   in ''
 
     orig_size=$(stat --printf=%s ${bin})
