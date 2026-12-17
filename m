From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ocamlPackages.camlid: init at 0.3
Date: Thu, 17 Dec 2026 11:06:03 +0000
Message-ID: <603639.patch.ab94a6826f86@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/ab94a6826f869f3807c317dc24d4658ade8282ea
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camlid/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/camlid/default.nix

diff --git a/pkgs/development/ocaml-modules/camlid/default.nix b/pkgs/development/ocaml-modules/camlid/default.nix
new file mode 100644
index 000000000000..12f378dc92c7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/camlid/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+
+  zarith,
+  ctypes,
+  dune-configurator,
+  fmt,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "camlid";
+  version = "0.3";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "4.14";
+
+  src = fetchFromGitHub {
+    owner = "bobot";
+    repo = "camlid";
+    tag = finalAttrs.version;
+    hash = "sha256-OOgI+xWxkmCntOsCVfwz+2Wu5GV0AURqS1ChKJQTgoQ=";
+  };
+
+  propagatedBuildInputs = [
+    dune-configurator
+    fmt
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "C Binding generator for OCaml inspired by camlidl";
+    homepage = "https://github.com/bobot/camlid";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ luc65r ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3e58b02dcdf9..05c30f45907a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -196,6 +196,8 @@ let
 
         camlgpc = callPackage ../development/ocaml-modules/camlgpc { };
 
+        camlid = callPackage ../development/ocaml-modules/camlid { };
+
         camlidl = callPackage ../development/tools/ocaml/camlidl { };
 
         camlimages = callPackage ../development/ocaml-modules/camlimages { };
