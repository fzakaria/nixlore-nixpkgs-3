From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamlPackages.frama-c-metacsl: init at 0.12
Date: Thu, 17 Dec 2026 16:44:53 +0000
Message-ID: <603834.patch.9897521595a7@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/9897521595a7681d4d14462cc3546b1042e3039c
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217164453.URhN7CFzGH1w9jhn5bc3eSmdSh8Ron-197-XD7DhXWs@z>

---
 .../ocaml-modules/frama-c-metacsl/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/frama-c-metacsl/default.nix

diff --git a/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix b/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix
new file mode 100644
index 000000000000..025fd92fc220
--- /dev/null
+++ b/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildDunePackage,
+  dune-site,
+  fetchFromGitLab,
+  frama-c,
+  withDeduce ? true,
+  swi-prolog,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "frama-c-metacsl";
+  version = "0.12";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "4.14";
+
+  src = fetchFromGitLab {
+    domain = "git.frama-c.com";
+    owner = "pub";
+    repo = "meta";
+    rev = finalAttrs.version;
+    hash = "sha256-tTOnkjpLmavniOZwzLfrzIyvLRZkw6PoC4H2a6V458k=";
+  };
+
+  propagatedBuildInputs = [
+    dune-site
+    frama-c
+  ]
+  ++ lib.optional withDeduce swi-prolog;
+
+  postPatch =
+    if withDeduce then
+      ''
+        patchShebangs --host deduce/run.pl
+      ''
+    else
+      ''
+        sed -i 's/(deduce[^)]*)//' dune
+      '';
+
+  meta = {
+    description = "Frama-C plugin for verification of high-level ACSL requirements";
+    homepage = "https://frama-c.com/fc-plugins/metacsl.html";
+    license = with lib.licenses; [ lgpl21Only ] ++ lib.optional withDeduce gpl3Only;
+    maintainers = with lib.maintainers; [ luc65r ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3e58b02dcdf9..0e035f952b78 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -729,6 +729,8 @@ let
           why3 = pkgs.why3.override { ocamlPackages = self; };
         };
 
+        frama-c-metacsl = callPackage ../development/ocaml-modules/frama-c-metacsl { };
+
         frei0r = callPackage ../development/ocaml-modules/frei0r {
           inherit (pkgs) frei0r;
         };
