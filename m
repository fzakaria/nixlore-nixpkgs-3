From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: fix cve-2015-8863
Date: Sat, 24 Sep 2016 22:52:44 +0000
Message-ID: <18936.patch.dff75185dcdd@nixpkgs.nixlore.dev>
In-Reply-To: <18936@nixpkgs.nixlore.dev>
References: <18936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18936/commits/dff75185dcdd0da265690709342ab683c307e615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lwn.net/Vulnerabilities/686291/
---
 pkgs/development/tools/jq/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index c509af871247..2aa415e23c1b 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -19,6 +19,15 @@ stdenv.mkDerivation {
     inherit (s) url sha256;
   };
 
+  patchFlags = [ "-p2" ];
+  patches = [
+    # cve-2015-8863
+    (fetchurl {
+      url = https://github.com/stedolan/jq/commit/8eb1367ca44e772963e704a700ef72ae2e12babd.patch;
+      sha256 = "0vwvgs4kfdq0h72syzkm87rz90h87j79y2whz32f8nq74shfhpdq";
+    })
+  ];
+
   # jq is linked to libjq:
   configureFlags = [
     "LDFLAGS=-Wl,-rpath,\\\${libdir}"
