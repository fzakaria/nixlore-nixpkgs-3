From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-cpp: init at 0.6.2
Date: Sun, 14 Jul 2019 22:13:40 +0000
Message-ID: <64747.patch.06761f446129@nixpkgs.nixlore.dev>
In-Reply-To: <64747@nixpkgs.nixlore.dev>
References: <64747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64747/commits/06761f4461298c142913e538ac06a248e637c010
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/yaml-cpp/default.nix            | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/yaml-cpp/default.nix

diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
new file mode 100644
index 000000000000..23928341b349
--- /dev/null
+++ b/pkgs/development/libraries/yaml-cpp/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "yaml-cpp";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "jbeder";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "16lclpa487yghf9019wymj419wkyx4795wv9q7539hhimajw9kpb";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A YAML parser and emitter in C++ ";
+    homepage = "https://github.com/jbeder/yaml-cpp";
+    maintainers = with maintainers; [ spacekookie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b56dbe6c156..9e50893cf3ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13838,6 +13838,8 @@ in
 
   yajl = callPackage ../development/libraries/yajl { };
 
+  yaml-cpp = callPackage ../development/libraries/yaml-cpp { };
+
   yder = callPackage ../development/libraries/yder { };
 
   yojimbo = callPackage ../development/libraries/yojimbo { };
