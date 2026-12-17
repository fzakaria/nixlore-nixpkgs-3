From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ppx_devtools-optcomp: init at 0.1
Date: Thu, 17 Dec 2026 20:55:12 +0000
Message-ID: <603924.patch.fea89a32d709@nixpkgs.nixlore.dev>
In-Reply-To: <603924@nixpkgs.nixlore.dev>
References: <603924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603924/commits/fea89a32d709f2d2e2e6f9402bf7747125b1b85d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ppx_devtools-optcomp/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_devtools-optcomp/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_devtools-optcomp/default.nix b/pkgs/development/ocaml-modules/ppx_devtools-optcomp/default.nix
new file mode 100644
index 000000000000..7f4cff3e7d4b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_devtools-optcomp/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  ppxlib,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_devtools-optcomp";
+  version = "0.1";
+
+  minimalOCamlVersion = "4.11";
+
+  src = fetchurl {
+    url = "https://github.com/ocsigen/ppx_devtools/releases/download/${finalAttrs.version}/ppx_devtools-${finalAttrs.version}.tbz";
+    hash = "sha256-Rq1OYqIT48CFLALNHMGC2I7ImvooSkWkMWz7P/wLy5w=";
+  };
+
+  propagatedBuildInputs = [ ppxlib ];
+
+  meta = {
+    description = "Lightweight ppx for conditional compilation";
+    license = with lib.licenses; WITH lgpl21Plus ocamlLgplLinkingException;
+    homepage = "https://github.com/ocsigen/ppx_devtools/";
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3e58b02dcdf9..660d44910c3f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1863,6 +1863,8 @@ let
 
         ppx_deriving_yojson = callPackage ../development/ocaml-modules/ppx_deriving_yojson { };
 
+        ppx_devtools-optcomp = callPackage ../development/ocaml-modules/ppx_devtools-optcomp { };
+
         ppx_expect_nobase = callPackage ../development/ocaml-modules/ppx_expect_nobase { };
 
         ppx_gen_rec = callPackage ../development/ocaml-modules/ppx_gen_rec { };
