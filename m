From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: Add semver helper
Date: Sat, 03 Mar 2018 00:41:35 +0000
Message-ID: <36233.patch.80dc7b6fbaec@nixpkgs.nixlore.dev>
In-Reply-To: <36233@nixpkgs.nixlore.dev>
References: <36233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36233/commits/80dc7b6fbaecbf6f5fbb2479b9a40a45f28a6e75
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/increase-semver.sh | 43 ++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 nixos/lib/increase-semver.sh

diff --git a/nixos/lib/increase-semver.sh b/nixos/lib/increase-semver.sh
new file mode 100644
index 000000000000..e92ac2d28e65
--- /dev/null
+++ b/nixos/lib/increase-semver.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env sh
+
+# https://github.com/fmahnke/shell-semver/blob/ba65f371f61b651ed95d6ebff42708f747e811b8/increment_version.sh
+
+# Increment a version string using Semantic Versioning (SemVer) terminology.
+# Parse command line options.
+
+function increaseSemver() {
+  v=$1
+
+  case $2 in
+    M ) major=true;;
+    m ) minor=true;;
+    p ) patch=true;;
+  esac
+
+  # Build array from version string.
+
+  a=( ${v//./ } )
+
+  # Increment version numbers as requested.
+
+  if [ ! -z $major ]
+  then
+    ((a[0]++))
+    a[1]=0
+    a[2]=0
+  fi
+
+  if [ ! -z $minor ]
+  then
+    ((a[1]++))
+    a[2]=0
+  fi
+
+  if [ ! -z $patch ]
+  then
+    ((a[2]++))
+  fi
+
+  echo "${a[0]}.${a[1]}.${a[2]}"
+}
+
