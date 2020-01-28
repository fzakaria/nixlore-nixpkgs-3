From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinnamon.updateScript: add updateScript
Date: Tue, 28 Jan 2020 20:53:12 +0000
Message-ID: <78729.patch.7a22a6a26f40@nixpkgs.nixlore.dev>
In-Reply-To: <78729@nixpkgs.nixlore.dev>
References: <78729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78729/commits/7a22a6a26f402d33121f834d1af87cb6eed75390
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/default.nix |  2 ++
 pkgs/desktops/cinnamon/update.nix  | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/update.nix

diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index b077ad184769..f1846d6befcd 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -1,6 +1,8 @@
 { pkgs, lib }:
 
 lib.makeScope pkgs.newScope (self: with self; {
+  updateScript = callPackage ./update.nix { };
+
   cinnamon-desktop = callPackage ./cinnamon-desktop { };
   cinnamon-menus = callPackage ./cinnamon-menus { };
   cinnamon-translations = callPackage ./cinnamon-translations { };
diff --git a/pkgs/desktops/cinnamon/update.nix b/pkgs/desktops/cinnamon/update.nix
new file mode 100644
index 000000000000..2a9f7c757aff
--- /dev/null
+++ b/pkgs/desktops/cinnamon/update.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, writeScript, callPackage, common-updater-scripts }:
+{
+  pname
+, attrPath ? "cinnamon.${pname}"
+
+, gh_repo ? pname
+, gh_owner ? "linuxmint"
+, gh_url ? "${gh_owner}/${gh_repo}"
+
+, semver ? ""
+}:
+
+let
+  bin = callPackage ./gh_update { };
+  updateScript = writeScript "cinnamon-update-script" ''
+    #!${stdenv.shell}
+    set -o errexit
+    attr_path="$1"
+    slug="$2"
+    semver_policy="$3"
+    PATH=${lib.makeBinPath [ common-updater-scripts bin ]}
+    latest_tag=$(gh_update "$slug" "$semver_policy")
+    update-source-version "$attr_path" "$latest_tag"
+  '';
+in [ updateScript attrPath gh_url semver ]
