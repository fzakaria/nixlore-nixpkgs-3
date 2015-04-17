From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] add emacs-packages-unstable-generate
Date: Fri, 17 Apr 2015 17:39:04 +0000
Message-ID: <7431.patch.0d6138fbd846@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/0d6138fbd846a4846c53c75c1ab8a9b4c358bc9f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs-packages-unstable-generate.sh       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100755 maintainers/scripts/emacs-packages-unstable-generate.sh

diff --git a/maintainers/scripts/emacs-packages-unstable-generate.sh b/maintainers/scripts/emacs-packages-unstable-generate.sh
new file mode 100755
index 000000000000..979a88a1f5e6
--- /dev/null
+++ b/maintainers/scripts/emacs-packages-unstable-generate.sh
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
+time elpa2nix -o pkgs/top-level/emacs-packages-unstable.json \
+     -i pkgs/top-level/emacs-packages.json \
+     http://orgmode.org/elpa/ \
+     http://melpa.org/packages/
+
+git add pkgs/top-level/emacs-packages-unstable.json
+git commit -m "update emacs-packages-unstable.json $(date --rfc-3339=seconds)"
