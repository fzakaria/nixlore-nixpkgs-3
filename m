From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/58] re-fix evaluation of libSystemClosure
Date: Sat, 17 Oct 2015 20:59:05 +0000
Message-ID: <10442.patch.c70ec3ec63dc@nixpkgs.nixlore.dev>
In-Reply-To: <10442@nixpkgs.nixlore.dev>
References: <10442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10442/commits/c70ec3ec63dc0ee995ac16cd6699d20934911353
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/pure-darwin/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/pure-darwin/default.nix b/pkgs/stdenv/pure-darwin/default.nix
index 860d2e0b54bf..5fbfb16a66ed 100644
--- a/pkgs/stdenv/pure-darwin/default.nix
+++ b/pkgs/stdenv/pure-darwin/default.nix
@@ -6,8 +6,7 @@
 
 let
   # libSystem and its transitive dependencies. Get used to this; it's a recurring theme in darwin land
-  libSystemClosure = if system == "x86_64-darwin"
-  then [
+  libSystemClosure = [
     "/usr/lib/libSystem.dylib"
     "/usr/lib/libSystem.B.dylib"
     "/usr/lib/libobjc.A.dylib"
@@ -17,16 +16,18 @@ let
     "/usr/lib/libc++.1.dylib"
     "/usr/lib/libDiagnosticMessagesClient.dylib"
     "/usr/lib/system"
-  ]
-  else [];
+  ];
 
-  fetch = { file, sha256 }: derivation ((import <nix/fetchurl.nix> {
+  fetch = { file, sha256 }: let drv = import <nix/fetchurl.nix> {
     url = "https://dl.dropboxusercontent.com/u/2857322/${file}";
     inherit sha256;
     executable = true;
-  }).drvAttrs // {
-    __impureHostDeps = libSystemClosure;
-  });
+  }; in
+  if drv.drvAttrs.system == "x86_64-darwin"
+    then derivation (drv.drvAttrs // {
+      __impureHostDeps = libSystemClosure;
+    })
+    else drv;
 
   bootstrapFiles = {
     sh    = fetch { file = "sh";    sha256 = "1qakpg37vl61jnkplz13m3g1csqr85cg8ybp6jwiv6apmg26isnm"; };
