From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitAndTools.overcommit: init at 0.46.0
Date: Fri, 18 Jan 2019 09:56:08 +0000
Message-ID: <54263.patch.4ae9fd32b1ab@nixpkgs.nixlore.dev>
In-Reply-To: <54263@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263/commits/4ae9fd32b1aba081ee9e335ce6bfa20160f1135f
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/default.nix                 |  2 +
 .../git-and-tools/overcommit/Gemfile          |  2 +
 .../git-and-tools/overcommit/Gemfile.lock     | 19 ++++++++
 .../git-and-tools/overcommit/default.nix      | 15 +++++++
 .../git-and-tools/overcommit/gemset.nix       | 44 +++++++++++++++++++
 5 files changed, 82 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/overcommit/Gemfile
 create mode 100644 pkgs/applications/version-management/git-and-tools/overcommit/Gemfile.lock
 create mode 100644 pkgs/applications/version-management/git-and-tools/overcommit/default.nix
 create mode 100644 pkgs/applications/version-management/git-and-tools/overcommit/gemset.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 58bd6a35f11d..5ac4b23b4406 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -141,6 +141,8 @@ let
 
   lab = callPackage ./lab { };
 
+  overcommit = callPackage ./overcommit { };
+
   pre-commit = callPackage ./pre-commit { };
 
   pass-git-helper = python3Packages.callPackage ./pass-git-helper { };
diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile b/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile
new file mode 100644
index 000000000000..39325c7561b3
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'overcommit'
diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile.lock b/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile.lock
new file mode 100644
index 000000000000..8967efea2181
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/overcommit/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    childprocess (0.9.0)
+      ffi (~> 1.0, >= 1.0.11)
+    ffi (1.10.0)
+    iniparse (1.4.4)
+    overcommit (0.46.0)
+      childprocess (~> 0.6, >= 0.6.3)
+      iniparse (~> 1.4)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  overcommit
+
+BUNDLED WITH
+   1.17.2
diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/default.nix b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
new file mode 100644
index 000000000000..eb1fcb5ab390
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
@@ -0,0 +1,15 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  inherit ruby;
+  pname = "overcommit";
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = "A fully configurable and extendable Git hook manager";
+    homepage = https://github.com/brigade/overcommit;
+    license = with licenses; mit;
+    maintainers = with maintainers; [ gerschtli ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/gemset.nix b/pkgs/applications/version-management/git-and-tools/overcommit/gemset.nix
new file mode 100644
index 000000000000..c48021221497
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/overcommit/gemset.nix
@@ -0,0 +1,44 @@
+{
+  childprocess = {
+    dependencies = ["ffi"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0a61922kmvcxyj5l70fycapr87gz1dzzlkfpq85rfqk5vdh3d28p";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  ffi = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0j8pzj8raxbir5w5k6s7a042sb5k02pg0f8s4na1r5lan901j00p";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  iniparse = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xbik6838gfh5yq9ahh1m7dzszxlk0g7x5lvhb8amk60mafkrgws";
+      type = "gem";
+    };
+    version = "1.4.4";
+  };
+  overcommit = {
+    dependencies = ["childprocess" "iniparse"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0jfgpprjkq7hkyk7z0wc8difnnzmvmkin0b3bgsmnh6vvpyrz0mn";
+      type = "gem";
+    };
+    version = "0.46.0";
+  };
+}
\ No newline at end of file
