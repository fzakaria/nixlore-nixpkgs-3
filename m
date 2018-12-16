From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] add nix precompiled binaries
Date: Sun, 16 Dec 2018 21:23:56 +0000
Message-ID: <52408.patch.a44b88bf149e@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/a44b88bf149e3d1ac6f6586d4a06f94318997256
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/infer/source.nix           | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/infer/source.nix

diff --git a/pkgs/development/tools/analysis/infer/source.nix b/pkgs/development/tools/analysis/infer/source.nix
new file mode 100644
index 000000000000..f973855b240c
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer/source.nix
@@ -0,0 +1,21 @@
+with import <nixpkgs> {};
+
+stdenv.mkDerivation rec {
+  name = "infer-v${version}";
+  version = "0.15.0";
+
+  # if source
+  src = fetchurl {
+    url = "https://github.com/facebook/infer/releases/download/v${version}/infer-osx-v${version}.tar.xz";
+    sha256 = "0f87b8fd68b62717b8c3c143aeaea38b5102435f80fff484cb570a51cf510f9c";
+  };
+
+  # linux
+  #url = "https://github.com/facebook/infer/releases/download/v0.15.0/infer-linux64-v0.15.0.tar.xz";
+  #sha256 = "f6eb98162927735e8c545528bb5a472312e5defcf0761e43c07c73fe214cb18a";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/infer* $out/bin/
+  '';
+}
