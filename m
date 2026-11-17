From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discourseAllPlugins: migrate to by-name
Date: Tue, 17 Nov 2026 00:39:33 +0000
Message-ID: <589257.patch.345dfacf7992@nixpkgs.nixlore.dev>
In-Reply-To: <589257@nixpkgs.nixlore.dev>
References: <589257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589257/commits/345dfacf799240d8a29f73558ceedb9090f1a420
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discourseAllPlugins/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                 | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/di/discourseAllPlugins/package.nix

diff --git a/pkgs/by-name/di/discourseAllPlugins/package.nix b/pkgs/by-name/di/discourseAllPlugins/package.nix
new file mode 100644
index 000000000000..b2fd27a27404
--- /dev/null
+++ b/pkgs/by-name/di/discourseAllPlugins/package.nix
@@ -0,0 +1,8 @@
+{
+  lib,
+  discourse,
+}:
+
+discourse.override {
+  plugins = lib.filter (p: p ? pluginName) (builtins.attrValues discourse.plugins);
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5103bdf36c47..01e56506a886 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1405,10 +1405,6 @@ with pkgs;
 
   datasette = with python3Packages; toPythonApplication datasette;
 
-  discourseAllPlugins = discourse.override {
-    plugins = lib.filter (p: p ? pluginName) (builtins.attrValues discourse.plugins);
-  };
-
   inherit (ocamlPackages) dot-merlin-reader;
 
   inherit (ocamlPackages) dune-release;
