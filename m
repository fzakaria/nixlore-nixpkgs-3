From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.field-reporter: init
Date: Fri, 11 Dec 2026 05:36:39 +0000
Message-ID: <600636.patch.498dbdcc0482@nixpkgs.nixlore.dev>
In-Reply-To: <600636@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636/commits/498dbdcc0482ac6e37527554806e5cc5cb0114d9
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously AutoOrder, automate various commonly language learning/mining related Anki related tasks. As mentioned in various famous language learning guides like TheMoeWay.

Used a patch from newer fork as original repo is not compatible with modern anki.
---
 pkgs/by-name/an/anki/addons/default.nix       |  2 +
 .../an/anki/addons/fieldreporter/default.nix  | 41 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/fieldreporter/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 68cda18fc101..033aa725e330 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -14,6 +14,8 @@
 
   crowdanki = callPackage ./crowdanki { };
 
+  fieldreporter = callPackage ./fieldreporter { };
+
   fsrs4anki-helper = callPackage ./fsrs4anki-helper { };
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
diff --git a/pkgs/by-name/an/anki/addons/fieldreporter/default.nix b/pkgs/by-name/an/anki/addons/fieldreporter/default.nix
new file mode 100644
index 000000000000..47ab67dfc608
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/fieldreporter/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  anki-utils,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "fieldreporter";
+  version = "0-unstable-2026-01-12";
+  src = fetchFromGitHub {
+    owner = "KamWithK";
+    repo = "FieldReporter";
+    rev = "10ebe8ccf6c20f8c41772f70dc9add2d33c54d4f";
+    sha256 = "5/cEv5f50/TYc+AnR0c+dVoNZkFhPKAHSgeyYhOapwM=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      name = "some-fixes-from-fork"; # see https://github.com/KamWithK/FieldReporter/pull/6 . the original repo seems to be unmaintained
+      url = "https://patch-diff.githubusercontent.com/raw/KamWithK/FieldReporter/pull/6.patch?full_index=1";
+      sha256 = "nIDRoJ3C5XY/h/S5z3z7g/WP3bJzM1ubmSyeboWNDJE=";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Various commonly manually handled Anki language learning/mining related tasks automated (previously auto reorder)";
+    longDescription = ''
+      The default addon config will not work correctly! See https://github.com/L-M-Sherlock/FieldReporter/blob/master/config.md for config options
+
+      This uses a newer fork, the original repo is incompatible with current anki.
+    '';
+    homepage = "https://github.com/KamWithK/FieldReporter";
+    license = lib.licenses.unfree; # no clear license
+    maintainers = with lib.maintainers; [ proitheus ];
+  };
+})
