From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Move pyenv
Date: Fri, 11 Sep 2015 00:36:17 +0000
Message-ID: <9784.patch.9b602379c0e1@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/9b602379c0e1b8dbcbb67dafdb4477050b64263f
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python/pyenv/default.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/python/pyenv/default.nix

diff --git a/pkgs/development/python/pyenv/default.nix b/pkgs/development/python/pyenv/default.nix
new file mode 100644
index 000000000000..94c1f96de2c3
--- /dev/null
+++ b/pkgs/development/python/pyenv/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+    name = "pyenv-${version}";
+    version = "20150901";
+
+    src = fetchurl {
+        url = "https://github.com/yyuu/pyenv/archive/v${version}.tar.gz";
+        sha256 = "1vmhk4sc8sgwbfwzypj4bbfmxk37g83a2mmzwa4n6z5li7nbik4d";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    installPhase = ''
+      copy() {
+          mkdir -p $out/share/
+          cp -r $@ $out/share/
+      }
+
+      copy bin libexec completions plugins pyenv.d
+
+      mkdir -p $out/bin/
+      ln -s ../share/libexec/pyenv $out/bin/pyenv
+    '';
+}
