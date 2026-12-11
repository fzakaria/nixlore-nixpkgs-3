From: "slashformotion" <45801817+slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount-format: init at 0.2.3
Date: Fri, 11 Dec 2026 19:55:44 +0000
Message-ID: <600986.patch.e4cbd14588e8@nixpkgs.nixlore.dev>
In-Reply-To: <600986@nixpkgs.nixlore.dev>
References: <600986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600986/commits/e4cbd14588e833ae0aa6d4c7f93c1fd983afbfdf
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beancount-format/package.nix | 87 ++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/be/beancount-format/package.nix

diff --git a/pkgs/by-name/be/beancount-format/package.nix b/pkgs/by-name/be/beancount-format/package.nix
new file mode 100644
index 000000000000..31933143b353
--- /dev/null
+++ b/pkgs/by-name/be/beancount-format/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  python3,
+  nix-update-script,
+  testers,
+  runCommand,
+  beancount,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "beancount-format";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "trim21";
+    repo = "beancount-format";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D2LmlNGCfCf2hvWhqmBopEo+Cv5CWslcPa47SlKraBM=";
+  };
+
+  cargoHash = "sha256-2isk5flar7+QQoBmD+7168a/JpUEc1pGft1FP3UzKr4=";
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9.]+)"
+    ];
+  };
+
+  doInstallCheck = true;
+  postInstallCheck = ''
+    $out/bin/beancount-format --help > /dev/null
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+
+    help = runCommand "${finalAttrs.pname}-help-test" { } ''
+      ${lib.getExe finalAttrs.finalPackage} --help > /dev/null
+      touch $out
+    '';
+
+    format =
+      # the goal is to make sure that after a formating, the file is still valid beancount "code"
+      runCommand "${finalAttrs.pname}-format-test"
+        {
+          nativeBuildInputs = [ beancount ];
+        }
+        ''
+          cat > ledger.beancount <<'EOF'
+          2024-01-01 open Assets:Cash
+          2024-01-01 open Expenses:Food
+
+          2024-01-02 * "Coffee"
+            Expenses:Food  5.00 EUR
+            Assets:Cash
+          EOF
+
+          ${lib.getExe finalAttrs.finalPackage} ledger.beancount
+
+          # check the the formated text does not change when formating again
+          ${lib.getExe finalAttrs.finalPackage} --exit-code ledger.beancount
+          bean-check ledger.beancount
+
+          touch $out
+        '';
+
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Beancount formater written in rust";
+    mainProgram = "beancount-format";
+    homepage = "https://github.com/trim21/beancount-format";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ slashformotion ];
+  };
+})
