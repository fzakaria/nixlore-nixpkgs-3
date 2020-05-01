From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add zeek plugin test
Date: Fri, 01 May 2020 05:29:54 +0000
Message-ID: <86435.patch.08ceb78445e4@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435/commits/08ceb78445e4c939e4579f12b9c4469526eb1355
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/default.nix           |  3 ++
 .../networking/ids/zeek/zeek-plguin.json      | 29 -------------------
 2 files changed, 3 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/networking/ids/zeek/zeek-plguin.json

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index dd11fde92d2f..685f9bd63b66 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -2,6 +2,9 @@
 , libmaxminddb, gperftools, python, swig, fetchpatch, caf }:
 let
   preConfigure = (import ./script.nix);
+  metron-bro-plugin-kafka = pkgs.fetchFromGitHub (builtins.fromJSON (builtins.readFile ./zeek-plugin.json)).metron-bro-plugin-kafka;
+  zeek-postgresql = pkgs.fetchFromGitHub (builtins.fromJSON (builtins.readFile ./zeek-plugin.json)).zeek-postgresql;
+  install_plugin = pkgs.writeScript "install_plugin" (import ./install_plugin.nix { });
 in
 stdenv.mkDerivation rec {
   pname = "zeek";
diff --git a/pkgs/applications/networking/ids/zeek/zeek-plguin.json b/pkgs/applications/networking/ids/zeek/zeek-plguin.json
deleted file mode 100644
index a2e80235254a..000000000000
--- a/pkgs/applications/networking/ids/zeek/zeek-plguin.json
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-    "IRC-Behavioral-Analysis": {
-        "owner": "GTrunSec",
-        "repo": "IRC-Behavioral-Analysis",
-        "rev": "3b2ec64f1f235f75cef0b4e79707b3ca9863abb3",
-        "sha256": "1xbksahi9a2g9gcwzc4k1bg488lc3mygs91x1sdjzn2w7229cvvc"
-    },
-
-    "metron-bro-plugin-kafka": {
-        "owner": "apache",
-        "repo": "metron-bro-plugin-kafka",
-        "rev": "9f2cb11c10722ee19eb57d213bb4af180ea4f12b",
-        "sha256": "1xbksahi9a2g9gcwzc4k1bg488lc3mygs91x1sdjzn2w7229cvvf"
-    },
-
-    "IRC-Zeek-package": {
-        "owner": "stratosphereips",
-        "repo": "IRC-Zeek-package",
-        "rev": "57310d1dc0340b547cf34d7179e629a15ce9253e",
-        "sha256": "08q21lmsc1hy3ihynsxjz26zwfl2da5k4dh8pw44b4wx426w3kqz"
-    },
-
-    "spl-spt": {
-        "owner": "GTrunSec",
-        "repo": "spl-spt",
-        "rev": "1e33d19c70e9827ccf3c1444c20c41f94d7abd25",
-        "sha256": "1vcgsxb0kd1mz7cyg3088sh67kd1wmkn3xmpyjsbygn0kfafzfx8"
-    }
-}
