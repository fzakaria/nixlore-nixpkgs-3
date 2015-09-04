From: "Will Price" <will.price94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add entr
Date: Fri, 04 Sep 2015 19:08:36 +0000
Message-ID: <9662.patch.008e2488f979@nixpkgs.nixlore.dev>
In-Reply-To: <9662@nixpkgs.nixlore.dev>
References: <9662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9662/commits/008e2488f97950414972ed0f8414fd4e1b14d2bd
X-GitHub-Login: willprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/entr/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/development/tools/entr/default.nix

diff --git a/pkgs/development/tools/entr/default.nix b/pkgs/development/tools/entr/default.nix
new file mode 100644
index 000000000000..c48469c33009
--- /dev/null
+++ b/pkgs/development/tools/entr/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl }:
+
+let version = "3.2"; in
+
+stdenv.mkDerivation {
+    name = "entr-${version}";
+    src = fetchurl {
+        url = "http://entrproject.org/code/${name}-${version}.tar.gz";
+        sha256 = "0ikigpfzyjmr8j6snwlvxzqamrjbhlv78m8w1h0h7kzczc5f1vmi";
+    };
+
+    enableParallelBuilding = true;
+
+    meta = {
+        homepage = "http://http://entrproject.org/";
+        description = "Run arbitrary commands when files change";
+        platforms = stdenv.lib.platforms.all;
+    };
+}
