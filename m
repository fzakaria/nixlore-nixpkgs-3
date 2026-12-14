From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telepresence2: add update script
Date: Mon, 14 Dec 2026 10:59:25 +0000
Message-ID: <602280.patch.9364e0f14203@nixpkgs.nixlore.dev>
In-Reply-To: <602280@nixpkgs.nixlore.dev>
References: <602280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602280/commits/9364e0f14203ffe42d7a8e9396a47f3a7e9e2417
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The helm chart schema is generated from the kubernetes JSON schema
matching the k8s.io/client-go version in go.mod. The generic updater
does not know about it, so every release that bumps client-go failed
the k8s-version-matches test and had to be fixed up by hand.

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/te/telepresence2/package.nix |  3 ++
 pkgs/by-name/te/telepresence2/update.sh   | 35 +++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100755 pkgs/by-name/te/telepresence2/update.sh

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index e9d7400f91aa..fdd14bda8219 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -84,6 +84,9 @@ buildGoModule rec {
 
   subPackages = [ "cmd/telepresence" ];
 
+  # also updates k8sVersion and the hash of k8sDefsJson
+  passthru.updateScript = ./update.sh;
+
   passthru.tests = {
     k8s-version-matches =
       runCommand "telepresence2-k8s-version-test"
diff --git a/pkgs/by-name/te/telepresence2/update.sh b/pkgs/by-name/te/telepresence2/update.sh
new file mode 100755
index 000000000000..3b69163f9d4c
--- /dev/null
+++ b/pkgs/by-name/te/telepresence2/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update nix gnused gawk
+
+set -euo pipefail
+
+attr=telepresence2
+file=pkgs/by-name/te/telepresence2/package.nix
+
+oldVersion=$(nix-instantiate --eval --raw -A "$attr.version")
+
+nix-update "$attr" "$@"
+
+newVersion=$(nix-instantiate --eval --raw -A "$attr.version")
+
+# keep the upstream source references in the comments in sync
+sed -i -e "s|/blob/v$oldVersion/|/blob/v$newVersion/|g" "$file"
+
+# The helm chart schema is generated from the kubernetes JSON schema matching
+# the k8s.io/client-go version in go.mod
+# ref: https://github.com/telepresenceio/telepresence/blob/7a2b9f553fb51ef252df957916c7b831bd65c1ce/build-aux/main.mk#L545
+src=$(nix-build --no-out-link -A "$attr.src")
+k8sVersion=$(awk '$1 == "k8s.io/client-go" { print $2 }' "$src/go.mod" | sed -e 's/^v0\./v1./')
+
+if [[ ! $k8sVersion =~ ^v1\.[0-9]+\.[0-9]+$ ]]; then
+  echo "could not determine the k8s version from go.mod, got: '$k8sVersion'" >&2
+  exit 1
+fi
+
+url="https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/$k8sVersion-standalone/_definitions.json"
+k8sDefsHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
+
+sed -i \
+  -e "s|k8sVersion = \"[^\"]*\";|k8sVersion = \"$k8sVersion\";|" \
+  -e "/k8sDefsJson = fetchurl {/,/};/ s|hash = \"[^\"]*\";|hash = \"$k8sDefsHash\";|" \
+  "$file"
