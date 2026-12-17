From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ocamlPackages.frama-c-typestates: init at 0.0.2-beta
Date: Thu, 17 Dec 2026 16:44:54 +0000
Message-ID: <603834.patch.6a99b4403c7c@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/6a99b4403c7cdfe8db2cb34acb096a9ded253582
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217164454.ceup2rnlV1W6p_wsoX-M0wf-Veag34A-fXyd5QwlKlU@z>

---
 .../frama-c-typestates/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/frama-c-typestates/default.nix

diff --git a/pkgs/development/ocaml-modules/frama-c-typestates/default.nix b/pkgs/development/ocaml-modules/frama-c-typestates/default.nix
new file mode 100644
index 000000000000..d71397099b78
--- /dev/null
+++ b/pkgs/development/ocaml-modules/frama-c-typestates/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitLab,
+  frama-c,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "frama-c-typestates";
+  version = "0.0.2-beta";
+
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "5.2";
+
+  src = fetchFromGitLab {
+    domain = "git.frama-c.com";
+    owner = "pub";
+    repo = "typestates";
+    rev = finalAttrs.version;
+    hash = "sha256-iZi27VHqRDJbxA4se90FmPJxEUawAj5h+LksavveXFY=";
+  };
+
+  propagatedBuildInputs = [
+    frama-c
+  ];
+
+  meta = {
+    description = "Frama-C plugin for specifying and verifying typestates properties";
+    homepage = "https://frama-c.com/fc-plugins/typestates.html";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ luc65r ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0e035f952b78..38f2ac41cbd9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -731,6 +731,8 @@ let
 
         frama-c-metacsl = callPackage ../development/ocaml-modules/frama-c-metacsl { };
 
+        frama-c-typestates = callPackage ../development/ocaml-modules/frama-c-typestates { };
+
         frei0r = callPackage ../development/ocaml-modules/frei0r {
           inherit (pkgs) frei0r;
         };
