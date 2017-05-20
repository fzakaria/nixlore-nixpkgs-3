From: "Andrew R. M" <andrewmiller237@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hss: init at 1.0.1
Date: Sat, 20 May 2017 05:11:08 +0000
Message-ID: <25936.patch.2cefff9c4c7d@nixpkgs.nixlore.dev>
In-Reply-To: <25936@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936/commits/2cefff9c4c7d8830bf5b733c50e32cf637ddeddb
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/hss/.bundle/config |  3 +++
 pkgs/tools/networking/hss/Gemfile        |  2 ++
 pkgs/tools/networking/hss/Gemfile.lock   | 13 +++++++++++++
 pkgs/tools/networking/hss/default.nix    | 18 ++++++++++++++++++
 pkgs/tools/networking/hss/gemset.nix     | 10 ++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 6 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/networking/hss/.bundle/config
 create mode 100644 pkgs/tools/networking/hss/Gemfile
 create mode 100644 pkgs/tools/networking/hss/Gemfile.lock
 create mode 100644 pkgs/tools/networking/hss/default.nix
 create mode 100644 pkgs/tools/networking/hss/gemset.nix

diff --git a/pkgs/tools/networking/hss/.bundle/config b/pkgs/tools/networking/hss/.bundle/config
new file mode 100644
index 000000000000..eec801cc549e
--- /dev/null
+++ b/pkgs/tools/networking/hss/.bundle/config
@@ -0,0 +1,3 @@
+---
+BUNDLE_PATH: "/tmp/vendor/bundle"
+BUNDLE_DISABLE_SHARED_GEMS: "true"
diff --git a/pkgs/tools/networking/hss/Gemfile b/pkgs/tools/networking/hss/Gemfile
new file mode 100644
index 000000000000..a71912d93cac
--- /dev/null
+++ b/pkgs/tools/networking/hss/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'hss'
diff --git a/pkgs/tools/networking/hss/Gemfile.lock b/pkgs/tools/networking/hss/Gemfile.lock
new file mode 100644
index 000000000000..d04bd45b51d2
--- /dev/null
+++ b/pkgs/tools/networking/hss/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    hss (1.0.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  hss
+
+BUNDLED WITH
+   1.14.6
diff --git a/pkgs/tools/networking/hss/default.nix b/pkgs/tools/networking/hss/default.nix
new file mode 100644
index 000000000000..9b66085d0213
--- /dev/null
+++ b/pkgs/tools/networking/hss/default.nix
@@ -0,0 +1,18 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv rec {
+  name = "hss-${version}";
+  version = "1.0.1";
+
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = ''
+      A SSH helper that uses regex and fancy expansion to dynamically manage SSH shortcuts.
+    '';
+    homepage    = https://github.com/akerl/hss;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ nixy ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/hss/gemset.nix b/pkgs/tools/networking/hss/gemset.nix
new file mode 100644
index 000000000000..720424fded8a
--- /dev/null
+++ b/pkgs/tools/networking/hss/gemset.nix
@@ -0,0 +1,10 @@
+{
+  hss = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0hdfpxxqsh6gisn8mm0knsl1aig9fir0h2x9sirk3gr36qbz5xa4";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b95035d02f5d..5c6c3b9b0651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18737,4 +18737,6 @@ with pkgs;
   xib2nib = callPackage ../development/tools/xib2nib {};
 
   linode-cli = callPackage ../tools/virtualization/linode-cli { };
+
+  hss = callPackage ../tools/networking/hss {};
 }
