From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lipx: init at 1.2
Date: Fri, 19 Jul 2019 05:47:59 +0000
Message-ID: <65055.patch.ee9fb46eec3c@nixpkgs.nixlore.dev>
In-Reply-To: <65055@nixpkgs.nixlore.dev>
References: <65055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65055/commits/ee9fb46eec3c9ea808c47515d2e2913834cc34b4
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lipx/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/lipx/default.nix

diff --git a/pkgs/tools/misc/lipx/default.nix b/pkgs/tools/misc/lipx/default.nix
new file mode 100644
index 000000000000..c57328ed5f36
--- /dev/null
+++ b/pkgs/tools/misc/lipx/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchFromGitHub, python }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "lipx-${version}";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "kylon";
+    repo = "Lipx";
+    rev = "1c01fcff06f1015750ad5461d5c898cba692326d";
+    sha256 = "0mgjpbzx9anap513wc4pn313k424hm93rvbxgdij54zps89k8qf9";
+  };
+
+  nativeBuildInputs = [ python ];
+
+  buildCommand = ''
+    install -vD $src/lipx.py $out/bin/lipx
+    chmod u+x $out/bin/lipx
+    patchShebangs $out/bin/lipx
+  '';
+
+  meta = {
+    description = "IPS patcher";
+    homepage = https://github.com/kylon/Lipx;
+    maintainers = [ maintainers.coconnor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f79a276e164..e64d290aa36b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2672,6 +2672,10 @@ in
 
   epubcheck = callPackage ../tools/text/epubcheck { };
 
+  lipx = callPackage ../tools/misc/lipx {
+    python = python3;
+  };
+
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
   s-tar = callPackage ../tools/archivers/s-tar {};
