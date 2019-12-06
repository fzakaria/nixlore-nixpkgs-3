From: "Pash Shocky" <pashashocky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.sentencepiece: init at 0.1.84
Date: Fri, 06 Dec 2019 15:33:52 +0000
Message-ID: <75106.patch.0ca68b6e7254@nixpkgs.nixlore.dev>
In-Reply-To: <75106@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106/commits/0ca68b6e7254ad011ce17e0f7f5ef47860d0edea
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sentencepiece/default.nix      | 15 +++++++++++++++
 pkgs/top-level/python-packages.nix                |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/sentencepiece/default.nix

diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
new file mode 100644
index 000000000000..ab7a5387c024
--- /dev/null
+++ b/pkgs/development/python-modules/sentencepiece/default.nix
@@ -0,0 +1,15 @@
+{ buildPythonPackage
+, stdenv
+, sentencepiece
+, pkgconfig
+}:
+
+buildPythonPackage rec {
+  pname = "sentencepiece";
+  inherit (sentencepiece) version src meta;
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ sentencepiece ];
+
+  sourceRoot = "source/python";
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b4552205d8f..f735e968b413 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1268,6 +1268,10 @@ in {
 
   selectors2 = callPackage ../development/python-modules/selectors2 { };
 
+  sentencepiece = callPackage ../development/python-modules/sentencepiece {
+    inherit (pkgs) sentencepiece pkgconfig;
+  };
+
   sentinel = callPackage ../development/python-modules/sentinel { };
 
   sentry-sdk = callPackage ../development/python-modules/sentry-sdk {};
