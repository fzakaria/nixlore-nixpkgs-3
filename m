From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init maintainers/scripts/update-hackage
Date: Mon, 27 May 2019 02:41:53 +0000
Message-ID: <62105.patch.571d83797bdd@nixpkgs.nixlore.dev>
In-Reply-To: <62105@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105/commits/571d83797bdd68a083dfb7a601d9276b7538f0d0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 3 scripts to update the haskell infra at https://github.com/NixOS/cabal2nix
This moves the command to regenerate pkgs/development/haskell-modules/hackage-packages.nix
in nixpkgs to ease the process.
The user still needs to download the hackage repo and point the script at it.
---
 maintainers/scripts/update-hackage           | 34 ++++++++++++++++++++
 maintainers/scripts/update-hackage-shell.nix |  9 ++++++
 2 files changed, 43 insertions(+)
 create mode 100755 maintainers/scripts/update-hackage
 create mode 100644 maintainers/scripts/update-hackage-shell.nix

diff --git a/maintainers/scripts/update-hackage b/maintainers/scripts/update-hackage
new file mode 100755
index 000000000000..c289a6e8a528
--- /dev/null
+++ b/maintainers/scripts/update-hackage
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell update-hackage-shell.nix -i sh
+
+set -eu -o pipefail
+
+exit_trap()
+{
+  local lc="$BASH_COMMAND" rc=$?
+  test $rc -eq 0 || echo "*** error $rc: $lc"
+}
+
+trap exit_trap EXIT
+
+
+if [ $# -ne 1 ]; then
+	echo "Usage: $0 <HACKAGE_REPO>"
+	echo "You can clone the hackage repository via:"
+	echo "git clone git@github.com:commercialhaskell/all-cabal-hashes.git --branch hackage"
+	exit 1
+fi
+
+HACKAGE_REPO="${1}"
+
+cd  "$HACKAGE_REPO"
+rm -f preferred-versions
+for n in */preferred-versions; do
+  cat >>preferred-versions "$n"
+  echo >>preferred-versions
+done
+cd -
+
+hackage2nix --nixpkgs="$NIXPKGS_ROOT" +RTS -M4G -RTS \
+	--config="pkgs/development/haskell-modules/configuration-hackage2nix.yaml" \
+	--hackage "$HACKAGE_REPO" --preferred-versions "$HACKAGE_REPO/preferred-versions"
diff --git a/maintainers/scripts/update-hackage-shell.nix b/maintainers/scripts/update-hackage-shell.nix
new file mode 100644
index 000000000000..03c656e207b6
--- /dev/null
+++ b/maintainers/scripts/update-hackage-shell.nix
@@ -0,0 +1,9 @@
+{ nixpkgs ? import ../.. { }
+}:
+with nixpkgs;
+mkShell {
+  buildInputs = [
+    haskellPackages.cabal2nix
+  ];
+  NIXPKGS_ROOT = toString ../..;
+}
