From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 03:05:01 +0000
Message-ID: <85841.patch.ce1cfe2bc36a@nixpkgs.nixlore.dev>
In-Reply-To: <85841@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841/commits/ce1cfe2bc36ab090d989bc1dc740173e85299421
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: reason-language-server is *not* compatible with ocaml 4.09
---
 .../tools/reason-language-server/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/reason-language-server/default.nix

diff --git a/pkgs/development/tools/reason-language-server/default.nix b/pkgs/development/tools/reason-language-server/default.nix
new file mode 100644
index 000000000000..b4ed321939f0
--- /dev/null
+++ b/pkgs/development/tools/reason-language-server/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, buildDunePackage, ocamlPackages, reason }:
+
+let compatibleReason = reason.override { inherit ocamlPackages; };
+in
+buildDunePackage rec {
+  pname = "reason-language-server";
+  version = "1.7.8";
+
+  buildInputs = with ocamlPackages; [ ocaml-migrate-parsetree compatibleReason uri ];
+
+  src = fetchFromGitHub {
+    owner = "jaredly";
+    repo = "reason-language-server";
+    rev = "${version}";
+    sha256 = "03l4fpqli6ma6nkhi168lizvd9nr1m4kbfqbmkwir6z67d51ybm9";
+  };
+
+  preConfigure = ''
+    # manually disable tests
+    rm test/dune util_tests/dune
+  '';
+
+  installPhase = ''
+    install -D _build/default/bin/Bin.exe $out/bin/reason-language-server
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0e9fb15131..ba121c8e9c38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1354,6 +1354,11 @@ in
 
   bs-platform = callPackage ../development/compilers/bs-platform {};
 
+  reason-language-server = callPackage ../development/tools/reason-language-server {
+    ocamlPackages = ocaml-ng.ocamlPackages_4_08;
+    inherit (ocaml-ng.ocamlPackages_4_08) buildDunePackage;
+  };
+
   c3d = callPackage ../applications/graphics/c3d {
     stdenv = gcc8Stdenv;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
