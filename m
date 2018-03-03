From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ammonite: Add update script
Date: Sat, 03 Mar 2018 00:41:36 +0000
Message-ID: <36233.patch.ac2a95ec6392@nixpkgs.nixlore.dev>
In-Reply-To: <36233@nixpkgs.nixlore.dev>
References: <36233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36233/commits/ac2a95ec6392158ff73b33b28726bb09adef465b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/update.sh | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/ammonite/update.sh

diff --git a/pkgs/development/tools/ammonite/update.sh b/pkgs/development/tools/ammonite/update.sh
new file mode 100644
index 000000000000..724b294aed59
--- /dev/null
+++ b/pkgs/development/tools/ammonite/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env sh
+
+set -e
+
+declare -r dir=$(dirname $(readlink -f $0))
+declare -r derivation="${dir}/default.nix"
+declare -r version=$(grep 'version =' "${derivation}" | sed 's|version = "\([0-9\.]*\)";|\1|' | tr -d '[:space:]')
+declare -r scalaVersion=$(grep 'scalaVersion =' "${derivation}" | sed 's|scalaVersion = "\([0-9\.]*\)";|\1|' | tr -d '[:space:]')
+declare -r sha256=$(grep 'sha256 =' "${derivation}" | sed 's|sha256 = "\([0-9a-z]*\)";|\1|' | tr -d '[:space:]')
+declare -r url=$(grep 'url =' "${derivation}" | sed 's|url = "\(.*\)";|\1|' | tr -d '[:space:]')
+
+source "${dir%%*pkgs/*}nixos/lib/increase-semver.sh"
+
+declare -r oldUrl=$(eval echo ${url})
+
+declare -r nextPatch=$(increaseSemver ${version} p)
+declare -r nextMinor=$(increaseSemver ${version} m)
+declare -r nextMajor=$(increaseSemver ${version} M)
+
+function checkForVersion() {
+  local nextVersion=$1
+  local nextUrl=$(echo ${oldUrl} | sed "s|${version}|${nextVersion}|g")
+
+  curl --output /dev/null --silent --head --fail "${nextUrl}" || return 1
+
+  declare -r sha=$(nix-prefetch-url "${nextUrl}")
+
+  sed -i "s|version = .*|version = \"${nextVersion}\";|g" ${derivation}
+  sed -i "s|sha256 = .*|sha256 = \"${sha}\";|g" ${derivation}
+}
+
+checkForVersion ${nextPatch} || checkForVersion ${nextMinor} || checkForVersion ${nextMajor} || echo "No update"
