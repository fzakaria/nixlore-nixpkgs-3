From: "Wolfgang Meier" <55190123+womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.primitive: init at 9.0.0
Date: Tue, 15 Dec 2026 20:39:46 +0000
Message-ID: <602945.patch.a7552fc19e84@nixpkgs.nixlore.dev>
In-Reply-To: <602945@nixpkgs.nixlore.dev>
References: <602945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602945/commits/a7552fc19e84fcea844e0d2c956eeb0f31eab495
X-GitHub-Login: womeier-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 .../rocq-modules/primitive/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/primitive/default.nix

diff --git a/pkgs/development/rocq-modules/primitive/default.nix b/pkgs/development/rocq-modules/primitive/default.nix
new file mode 100644
index 000000000000..2a9c9c218663
--- /dev/null
+++ b/pkgs/development/rocq-modules/primitive/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "primitive";
+  owner = "peregrine-project";
+  repo = "rocq-primitive";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    lib.switch rocq-core.rocq-version [
+      (case (lib.versions.range "9.0" "9.3") "9.0.0")
+    ] null;
+
+  release."9.0.0".hash = "sha256-AGVYWIiAe/cmAffV6jDHc166yUg1zDFzUj6b1NvWyvk=";
+  releaseRev = v: v;
+
+  useDune = true;
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    dune runtest -p rocq-primitive
+    runHook postCheck
+  '';
+
+  # This OCaml library has no Rocq theories for the default install phase to move.
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix="$out" --libdir="$OCAMLFIND_DESTDIR" rocq-primitive
+    rm "$out/bin/axioms"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "OCaml library for primitive objects in code extracted from Rocq";
+    maintainers = with lib.maintainers; [
+      womeier
+      _4ever2
+    ];
+    license = lib.licenses.lgpl21Only;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 4c9ad3cefe4b..e41e422128c2 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -211,6 +211,7 @@ let
       parsec = callPackage ../development/rocq-modules/parsec { };
       parseque = callPackage ../development/rocq-modules/parseque { };
       pocklington = callPackage ../development/rocq-modules/pocklington { };
+      primitive = callPackage ../development/rocq-modules/primitive { };
       QuickChick = callPackage ../development/rocq-modules/QuickChick { };
       read-file = callPackage ../development/rocq-modules/read-file { };
       reglang = callPackage ../development/rocq-modules/reglang { };
