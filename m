From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remane test-eval-release.sh to eval-release.sh
Date: Sat, 24 Nov 2018 18:37:11 +0000
Message-ID: <50990.patch.ea90e519a20d@nixpkgs.nixlore.dev>
In-Reply-To: <50990@nixpkgs.nixlore.dev>
References: <50990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50990/commits/ea90e519a20df55f1842d0ce37a8db0c69412bad
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this script can also be used for non testing purposes.
---
 maintainers/scripts/eval-release.sh      | 7 +++++++
 maintainers/scripts/test-eval-release.sh | 7 -------
 2 files changed, 7 insertions(+), 7 deletions(-)
 create mode 100755 maintainers/scripts/eval-release.sh
 delete mode 100755 maintainers/scripts/test-eval-release.sh

diff --git a/maintainers/scripts/eval-release.sh b/maintainers/scripts/eval-release.sh
new file mode 100755
index 000000000000..9ef531319e4d
--- /dev/null
+++ b/maintainers/scripts/eval-release.sh
@@ -0,0 +1,7 @@
+#! /bin/sh
+
+if [[ -z "$VERBOSE" ]]; then
+  echo "You may set VERBOSE=1 to see debug output or to any other non-empty string to make this script completely silent"
+fi
+unset HOME NIXPKGS_CONFIG # Force empty config
+nix-instantiate --strict --eval-only --xml --show-trace "$(dirname "$0")"/eval-release.nix 2>&1 > /dev/null
diff --git a/maintainers/scripts/test-eval-release.sh b/maintainers/scripts/test-eval-release.sh
deleted file mode 100755
index 9ef531319e4d..000000000000
--- a/maintainers/scripts/test-eval-release.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#! /bin/sh
-
-if [[ -z "$VERBOSE" ]]; then
-  echo "You may set VERBOSE=1 to see debug output or to any other non-empty string to make this script completely silent"
-fi
-unset HOME NIXPKGS_CONFIG # Force empty config
-nix-instantiate --strict --eval-only --xml --show-trace "$(dirname "$0")"/eval-release.nix 2>&1 > /dev/null
