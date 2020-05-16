From: "Max Veytsman" <maxim@ontoillogical.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htmlbeautifier: init at 1.3.1
Date: Sat, 16 May 2020 07:04:38 +0000
Message-ID: <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
In-Reply-To: <87928@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928/commits/7e91825e09a05c1f026a07321321b91fadaefa42
X-GitHub-Login: mveytsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/htmlbeautifier/Gemfile    |  3 +++
 .../web/htmlbeautifier/Gemfile.lock            | 13 +++++++++++++
 .../development/web/htmlbeautifier/default.nix | 18 ++++++++++++++++++
 pkgs/development/web/htmlbeautifier/gemset.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                |  2 ++
 5 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/web/htmlbeautifier/Gemfile
 create mode 100644 pkgs/development/web/htmlbeautifier/Gemfile.lock
 create mode 100644 pkgs/development/web/htmlbeautifier/default.nix
 create mode 100644 pkgs/development/web/htmlbeautifier/gemset.nix

diff --git a/pkgs/development/web/htmlbeautifier/Gemfile b/pkgs/development/web/htmlbeautifier/Gemfile
new file mode 100644
index 000000000000..528ac1528e57
--- /dev/null
+++ b/pkgs/development/web/htmlbeautifier/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org' do
+  gem 'htmlbeautifier'
+end
diff --git a/pkgs/development/web/htmlbeautifier/Gemfile.lock b/pkgs/development/web/htmlbeautifier/Gemfile.lock
new file mode 100644
index 000000000000..03d84785aa67
--- /dev/null
+++ b/pkgs/development/web/htmlbeautifier/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    htmlbeautifier (1.3.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  htmlbeautifier!
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
new file mode 100644
index 000000000000..4e49b5d905e9
--- /dev/null
+++ b/pkgs/development/web/htmlbeautifier/default.nix
@@ -0,0 +1,18 @@
+{ lib, bundlerApp, bundlerUpdateScript, ruby }:
+
+bundlerApp {
+  inherit ruby;
+  pname = "htmlbeautifier";
+  gemdir = ./.;
+  exes = [ "htmlbeautifier" ];
+
+  passthru.updateScript = bundlerUpdateScript "htmlbeautifier";
+
+  meta = with lib; {
+    description = "A normaliser/beautifier for HTML that also understands embedded Ruby, ideal for tidying up Rails templates";
+    homepage = "https://github.com/threedaymonk/htmlbeautifier";
+    license = licenses.mit;
+    platforms = ruby.meta.platforms;
+    maintainers =  with maintainers; [ mveytsman ];
+  };
+}
diff --git a/pkgs/development/web/htmlbeautifier/gemset.nix b/pkgs/development/web/htmlbeautifier/gemset.nix
new file mode 100644
index 000000000000..fc849a68caee
--- /dev/null
+++ b/pkgs/development/web/htmlbeautifier/gemset.nix
@@ -0,0 +1,12 @@
+{
+  htmlbeautifier = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17015f37xrrkzvw1mdvxlyk6iam5p8h5d4my39rd96lnc1mvkw8s";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4042c00101..1becdb7f8b37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14187,6 +14187,8 @@ with pkgs;
 
   ccloud-cli = callPackage ../development/tools/ccloud-cli { };
 
+  htmlbeautifier = callPackage ../development/web/htmlbeautifier { };
+
   htmlunit-driver = callPackage ../development/tools/selenium/htmlunit-driver { };
 
   hyenae = callPackage ../tools/networking/hyenae { };
