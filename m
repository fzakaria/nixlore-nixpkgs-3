From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] emacs-packages: Add simple org-packages update wrapper script
Date: Sun, 18 Aug 2019 10:12:19 +0000
Message-ID: <66819.patch.316f68552b38@nixpkgs.nixlore.dev>
In-Reply-To: <66819@nixpkgs.nixlore.dev>
References: <66819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66819/commits/316f68552b38e31337b37584b2af7e933ee974c3
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/update-org | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100755 pkgs/applications/editors/emacs-modes/update-org

diff --git a/pkgs/applications/editors/emacs-modes/update-org b/pkgs/applications/editors/emacs-modes/update-org
new file mode 100755
index 000000000000..2119a1672287
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/update-org
@@ -0,0 +1,4 @@
+#! /usr/bin/env nix-shell
+#! nix-shell --show-trace ./emacs2nix.nix -i bash
+
+exec org-packages.sh --names $EMACS2NIX/names.nix -o org-generated.nix
