From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] systemd-journal2gelf: fix after godeps changes
Date: Wed, 23 Nov 2016 17:17:32 +0000
Message-ID: <20659.patch.58b9d16b1247@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/58b9d16b1247d0d4b926c413f09253cc8e8f92a2
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/systemd-journal2gelf/default.nix |  2 +-
 pkgs/tools/system/systemd-journal2gelf/deps.json   | 11 -----------
 pkgs/tools/system/systemd-journal2gelf/deps.nix    | 11 +++++++++++
 3 files changed, 12 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/tools/system/systemd-journal2gelf/deps.json
 create mode 100644 pkgs/tools/system/systemd-journal2gelf/deps.nix

diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index 43925411af95..59df5ee90a4e 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -13,7 +13,7 @@ buildGoPackage rec {
     sha256 = "012fmnb44681dgz21n1dlb6vh923bpk5lkqir1q40kfz6pacq64n";
   };
 
-  goDeps = ./deps.json;
+  goDeps = ./deps.nix;
 
   meta = with stdenv.lib; {
     description = "Export entries from systemd's journal and send them to a graylog server using gelf";
diff --git a/pkgs/tools/system/systemd-journal2gelf/deps.json b/pkgs/tools/system/systemd-journal2gelf/deps.json
deleted file mode 100644
index ce661d1d9860..000000000000
--- a/pkgs/tools/system/systemd-journal2gelf/deps.json
+++ /dev/null
@@ -1,11 +0,0 @@
-[
-  {
-    "goPackagePath": "github.com/DECK36/go-gelf",
-    "fetch": {
-      "type": "git",
-      "url": "https://github.com/DECK36/go-gelf",
-      "rev": "4bc6123df0946a1c23fd54e0c1d0ed68b44fd99f",
-      "sha256": "071zdwcl8ld05gv88yym1p7xq72igd6jj05n5d7v01hn6rvj48ay"
-    }
-  }
-]
\ No newline at end of file
diff --git a/pkgs/tools/system/systemd-journal2gelf/deps.nix b/pkgs/tools/system/systemd-journal2gelf/deps.nix
new file mode 100644
index 000000000000..2e0988e81054
--- /dev/null
+++ b/pkgs/tools/system/systemd-journal2gelf/deps.nix
@@ -0,0 +1,11 @@
+[
+{
+  goPackagePath = "github.com/DECK36/go-gelf";
+  fetch = {
+    type = "git";
+    url = "https://github.com/DECK36/go-gelf";
+    rev = "4bc6123df0946a1c23fd54e0c1d0ed68b44fd99f";
+    sha256 = "071zdwcl8ld05gv88yym1p7xq72igd6jj05n5d7v01hn6rvj48ay";
+  };
+}
+]
