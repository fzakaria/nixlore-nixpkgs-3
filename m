From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bamf: hardcode path to index
Date: Sat, 09 Feb 2019 03:00:26 +0000
Message-ID: <55470.patch.5121e5ad079a@nixpkgs.nixlore.dev>
In-Reply-To: <55470@nixpkgs.nixlore.dev>
References: <55470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470/commits/5121e5ad079acbc7d6e114842bcb9b23b4b911a4
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bamf/bamf-index.patch | 13 +++++++++++++
 pkgs/development/libraries/bamf/default.nix      |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/bamf/bamf-index.patch

diff --git a/pkgs/development/libraries/bamf/bamf-index.patch b/pkgs/development/libraries/bamf/bamf-index.patch
new file mode 100644
index 000000000000..3cf19c2c75f9
--- /dev/null
+++ b/pkgs/development/libraries/bamf/bamf-index.patch
@@ -0,0 +1,13 @@
+diff --git a/src/bamf-matcher.c b/src/bamf-matcher.c
+index 52dbd3a..b7167a4 100644
+--- a/src/bamf-matcher.c
++++ b/src/bamf-matcher.c
+@@ -1405,7 +1405,7 @@ fill_desktop_file_table (BamfMatcher * self,
+ 
+       bamf_matcher_add_new_monitored_directory (self, directory);
+ 
+-      bamf_file = g_build_filename (directory, BAMF_INDEX_NAME, NULL);
++      bamf_file = g_build_filename ("/run/current-system/sw/share/applications", BAMF_INDEX_NAME, NULL);
+ 
+       if (g_file_test (bamf_file, G_FILE_TEST_EXISTS))
+         {
diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
index e62000081a5e..a98938c9ba9a 100644
--- a/pkgs/development/libraries/bamf/default.nix
+++ b/pkgs/development/libraries/bamf/default.nix
@@ -52,6 +52,11 @@ stdenv.mkDerivation rec {
 
   passthru.update-index = update-bamf-index;
 
+  patches = [
+    # Hardcode path to index as it will never be it XDG_DATA_DIRS
+    ./bamf-index.patch
+  ];
+
   # Fix hard-coded path
   # https://bugs.launchpad.net/bamf/+bug/1780557
   postPatch = ''
