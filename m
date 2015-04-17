From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] add emacs-packages-generate
Date: Fri, 17 Apr 2015 17:39:01 +0000
Message-ID: <7431.patch.8fa1e1303165@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/8fa1e1303165722139e53e2861f979138bad3f43
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/emacs-packages-generate.sh        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100755 maintainers/scripts/emacs-packages-generate.sh

diff --git a/maintainers/scripts/emacs-packages-generate.sh b/maintainers/scripts/emacs-packages-generate.sh
new file mode 100755
index 000000000000..5be358fa8d41
--- /dev/null
+++ b/maintainers/scripts/emacs-packages-generate.sh
@@ -0,0 +1,19 @@
+#!/bin/sh
+
+if ! git diff-files --quiet --ignore-submodules -- ; then
+    echo "Please commit your changes first!"
+    exit 1
+fi
+
+if ! git diff-index --cached --quiet HEAD --ignore-submodules -- ; then
+    echo "Please commit your changes first!"
+    exit 1
+fi
+
+time elpa2nix -o pkgs/top-level/emacs-packages.json \
+     http://elpa.gnu.org/packages \
+     http://stable.melpa.org/packages \
+     http://marmalade-repo.org/packages
+
+git add pkgs/top-level/emacs-packages.json
+git commit -m "update emacs-packages.json $(date --rfc-3339=seconds)"
