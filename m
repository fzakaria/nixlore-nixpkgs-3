From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vagrant: add update script
Date: Fri, 02 Aug 2019 15:44:25 +0000
Message-ID: <65800.patch.0764391ff8fe@nixpkgs.nixlore.dev>
In-Reply-To: <65800@nixpkgs.nixlore.dev>
References: <65800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65800/commits/0764391ff8fe910844a2a38923350ef7979744dc
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Gemfile and Gemfile.lock were removed in 16a8e49ae9c54e05e76a486457c42e31eee264de, we need an easy to update the gemset.nix using the Vagrant source.

This update.sh script updates the version and hash of vagrant and generates a new gemset.nix using a temporary copy of the vagrant source code.

See discussion in #64302
---
 pkgs/development/tools/vagrant/default.nix |  1 +
 pkgs/development/tools/vagrant/update.sh   | 33 ++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100755 pkgs/development/tools/vagrant/update.sh

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 03bbe0f52e5f..e06d9836c21a 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -96,6 +96,7 @@ in buildRubyGem rec {
 
   passthru = {
     inherit ruby deps;
+    updateScript = ./update.sh;
   };
 
   meta = with lib; {
diff --git a/pkgs/development/tools/vagrant/update.sh b/pkgs/development/tools/vagrant/update.sh
new file mode 100755
index 000000000000..13ab4de882ac
--- /dev/null
+++ b/pkgs/development/tools/vagrant/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts
+
+set -eu -o pipefail
+
+oldVersion="$(nix-instantiate --eval -E "with import ./. {}; vagrant.version or (builtins.parseDrvName vagrant.name).version" | tr -d '"')"
+latestTag="$(git ls-remote --tags --sort="v:refname" git://github.com/hashicorp/vagrant.git | grep -v '\{\}' | grep -v '\-rc' | tail -1 | sed 's|^.*/v\(.*\)|\1|')"
+
+if [ ! "${oldVersion}" = "${latestTag}" ]; then
+
+    update-source-version vagrant "${latestTag}"
+
+    nixpkgs="$(git rev-parse --show-toplevel)"
+    default_nix="$nixpkgs/pkgs/development/tools/vagrant/default.nix"
+    tmp_dir=$(mktemp -d -t nixpkgs-vagrant-XXXXXXX)
+
+    git clone https://github.com/hashicorp/vagrant.git "$tmp_dir"
+    cd "$tmp_dir"
+    git checkout $(git describe --tags $(git rev-list --tags --max-count=1))
+
+    nix-shell -p bundler --run 'bundle lock'
+    nix-shell -p bundix --run 'bundix'
+
+    cd "$nixpkgs/pkgs/development/tools/vagrant/"
+    cp "$tmp_dir/gemset.nix" .
+
+    rm -rf "$tmp_dir"
+
+    echo "vagrant has been updated to $latestTag."
+
+else
+    echo "vagrant is already up-to-date"
+fi
