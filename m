From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homesick: init at 1.1.3
Date: Tue, 19 Jan 2016 01:18:28 +0000
Message-ID: <12465.patch.473ddb1cc1fc@nixpkgs.nixlore.dev>
In-Reply-To: <12465@nixpkgs.nixlore.dev>
References: <12465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12465/commits/473ddb1cc1fce9ac9e08051e659e76501c908492
X-GitHub-Login: aaronschif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   |  1 +
 pkgs/tools/misc/homesick/Gemfile      |  3 +++
 pkgs/tools/misc/homesick/Gemfile.lock | 15 ++++++++++++++
 pkgs/tools/misc/homesick/default.nix  | 28 +++++++++++++++++++++++++++
 pkgs/tools/misc/homesick/gemset.nix   | 16 +++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 6 files changed, 65 insertions(+)
 create mode 100644 pkgs/tools/misc/homesick/Gemfile
 create mode 100644 pkgs/tools/misc/homesick/Gemfile.lock
 create mode 100644 pkgs/tools/misc/homesick/default.nix
 create mode 100644 pkgs/tools/misc/homesick/gemset.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3d7e2be1553e..329a8d35735f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -7,6 +7,7 @@
      so it's easy to ping a package @maintainer.
   */
 
+  aaronschif = "Aaron Schif <aaronschif@gmail.com>";
   a1russell = "Adam Russell <adamlr6+pub@gmail.com>";
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
diff --git a/pkgs/tools/misc/homesick/Gemfile b/pkgs/tools/misc/homesick/Gemfile
new file mode 100644
index 000000000000..fb1d6a5584f9
--- /dev/null
+++ b/pkgs/tools/misc/homesick/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "homesick"
diff --git a/pkgs/tools/misc/homesick/Gemfile.lock b/pkgs/tools/misc/homesick/Gemfile.lock
new file mode 100644
index 000000000000..cac0e8d083ef
--- /dev/null
+++ b/pkgs/tools/misc/homesick/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    homesick (1.1.3)
+      thor (>= 0.14.0)
+    thor (0.19.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  homesick
+
+BUNDLED WITH
+   1.10.6
diff --git a/pkgs/tools/misc/homesick/default.nix b/pkgs/tools/misc/homesick/default.nix
new file mode 100644
index 000000000000..9ea54f1f0b32
--- /dev/null
+++ b/pkgs/tools/misc/homesick/default.nix
@@ -0,0 +1,28 @@
+{ lib, bundlerEnv, git}:
+bundlerEnv {
+  name = "homesick-1.1.3";
+
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
+  # Cannot use `wrapProgram` because the the help is aware of the file name.
+  postInstall = ''
+    rm $out/bin/thor
+    sed 1a'ENV["PATH"] = "${git}/bin:#{ENV["PATH"] ? ":#{ENV["PATH"]}" : "" }"' -i $out/bin/homesick
+  '';
+
+  meta = with lib; {
+    description = "Your home directory is your castle. Don't leave your dotfiles behind.";
+    long_description =
+      ''
+        Homesick is sorta like rip, but for dotfiles. It uses git to clone a repository containing
+        dotfiles, and saves them in ~/.homesick. It then allows you to symlink all the dotfiles into
+        place with a single command.
+      '';
+    homepage = https://github.com/technicalpickles/homesick;
+    license = licenses.mit;
+    maintainers = with maintainers; [ aaronschif ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/homesick/gemset.nix b/pkgs/tools/misc/homesick/gemset.nix
new file mode 100644
index 000000000000..b4a3b608bcb1
--- /dev/null
+++ b/pkgs/tools/misc/homesick/gemset.nix
@@ -0,0 +1,16 @@
+{
+  homesick = {
+    version = "1.1.3";
+    source = {
+        type = "gem";
+        sha256 = "1pqsnbykisc6qamkz1gcbgis4az95sggxfdkq9v5hjr1a46q0s91";
+    };
+  };
+  thor = {
+      version = "0.19.1";
+      source = {
+          type = "gem";
+          sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+      };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db389d42c351..fc32758ac86c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1881,6 +1881,8 @@ let
     lua = lua5;
   };
 
+  homesick = callPackage ../tools/misc/homesick { };
+
   honcho = callPackage ../tools/system/honcho { };
 
   horst = callPackage ../tools/networking/horst { };
