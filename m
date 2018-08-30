From: "Renato Florentino Garcia" <fgarcia.renato@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snakemake: init at 5.2.2
Date: Thu, 30 Aug 2018 23:30:08 +0000
Message-ID: <45828.patch.d44ff4fe7760@nixpkgs.nixlore.dev>
In-Reply-To: <45828@nixpkgs.nixlore.dev>
References: <45828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45828/commits/d44ff4fe77607983228121e78bd7bd234b794eb7
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/snakemake/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/science/misc/snakemake/default.nix

diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
new file mode 100644
index 000000000000..485293a66f20
--- /dev/null
+++ b/pkgs/applications/science/misc/snakemake/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromBitbucket, python }:
+
+let
+  version = "5.2.2";
+  sha256 = "08nf0kfkj9wipaskmxpsv3ndha0wgkmmgb2hpdkkkzdz6n3l9bkq";
+in python.buildPythonApplication {
+  inherit version;
+  pname = "snakemake";
+
+  src = fetchFromBitbucket {
+    owner = "snakemake";
+    repo = "snakemake";
+    rev = "v${version}";
+    inherit sha256;
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    python.appdirs
+    python.datrie
+    python.ConfigArgParse
+    python.pyyaml
+    python.jsonschema
+    python.ratelimiter
+    python.docutils
+    python.wrapt
+    python.requests
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://snakemake.bitbucket.io;
+    description = "Workflow management system that aims to reduce the complexity of creating workflows.";
+    license = licenses.mit;
+    longDescription = ''
+      Snakemake is a workflow management system that aims to reduce the complexity of
+      creating workflows by providing a fast and comfortable execution environment,
+      together with a clean and readable specification language in Python style. Snakemake
+      workflows are essentially Python scripts extended by declarative code to define
+      rules. Rules describe how to create output files from input files.
+    '';
+    platforms = platforms.all;
+    maintainers = [ maintainers.renatoGarcia ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7604bf494149..099335fc825e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8679,6 +8679,8 @@ with pkgs;
 
   smc = callPackage ../tools/misc/smc { };
 
+  snakemake = callPackage ../applications/science/misc/snakemake { python = python3Packages; };
+
   snowman = qt5.callPackage ../development/tools/analysis/snowman { };
 
   sparse = callPackage ../development/tools/analysis/sparse { };
