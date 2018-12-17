From: "Matthew Harm Bekkema" <mbekkema97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vagrant: Install vagrant-libvirt as system plugin
Date: Mon, 17 Dec 2018 00:28:12 +0000
Message-ID: <52413.patch.245ba973d9bb@nixpkgs.nixlore.dev>
In-Reply-To: <52413@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413/commits/245ba973d9bbcf44deac8d6279ed2e2598ea4441
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix             | 5 +++++
 pkgs/development/tools/vagrant/vagrant-libvirt.json.in | 9 +++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/vagrant/vagrant-libvirt.json.in

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index cdfdb9077a37..84871f9bdefb 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -62,6 +62,11 @@ in buildRubyGem rec {
 
     mkdir -p "$out/vagrant-plugins/plugins.d"
     echo '{}' > "$out/vagrant-plugins/plugins.json"
+  '' +
+  lib.optionalString withLibvirt ''
+    substitute ${./vagrant-libvirt.json.in} $out/vagrant-plugins/plugins.d/vagrant-libvirt.json \
+      --subst-var-by ruby_version ${ruby.version} \
+      --subst-var-by vagrant_version ${version}
   '';
 
   installCheckPhase = ''
diff --git a/pkgs/development/tools/vagrant/vagrant-libvirt.json.in b/pkgs/development/tools/vagrant/vagrant-libvirt.json.in
new file mode 100644
index 000000000000..22060e1c2db7
--- /dev/null
+++ b/pkgs/development/tools/vagrant/vagrant-libvirt.json.in
@@ -0,0 +1,9 @@
+{
+  "vagrant-libvirt": {
+    "ruby_version":"@ruby_version@",
+    "vagrant_version":"@vagrant_version@",
+    "gem_version":"",
+    "require":"",
+    "sources":[]
+  }
+}
