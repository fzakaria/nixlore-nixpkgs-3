From: "Daniel Hahler" <git@thequod.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add new derivation "awesome-git", based on awesome
Date: Tue, 10 Mar 2015 19:02:45 +0000
Message-ID: <6745.patch.094e3a03907f@nixpkgs.nixlore.dev>
In-Reply-To: <6745@nixpkgs.nixlore.dev>
References: <6745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6745/commits/094e3a03907f5973c09430a9161fa5a69bcde2b5
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/awesome/git.nix             | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  4 ++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/window-managers/awesome/git.nix

diff --git a/pkgs/applications/window-managers/awesome/git.nix b/pkgs/applications/window-managers/awesome/git.nix
new file mode 100644
index 000000000000..273ea55b0b36
--- /dev/null
+++ b/pkgs/applications/window-managers/awesome/git.nix
@@ -0,0 +1,17 @@
+{ stdenv, awesome, fetchFromGitHub, ... }:
+
+let
+  version = "3.6-git-g4636b11";  # "git describe: v3.5.2-398-g4636b11"
+in
+stdenv.lib.overrideDerivation awesome (attrs: {
+  name = "awesome-${version}";
+
+  src = fetchFromGitHub {
+    owner = "awesomeWM";
+    repo = "awesome";
+    rev = "4636b111b444c874f1f5f41427f8f5d2a9bae556";
+    sha256 = "1rvcm8rsy288z6r2k3myx4p13vxp97fxkf328mylfgk58ynfhm45";
+  };
+
+  prePatch = ''printf ${version} > .version_stamp'';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c701ecac74b8..f8847c43d3e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9741,6 +9741,10 @@ let
     cairo = cairo.override { xcbSupport = true; };
     luaPackages = luaPackages.override { inherit lua; };
   };
+  awesome-git = callPackage ../applications/window-managers/awesome/git.nix {
+    cairo = cairo.override { xcbSupport = true; };
+    luaPackages = luaPackages.override { inherit lua; };
+  };
   awesome = awesome-3-5;
 
   inherit (gnome3) baobab;
