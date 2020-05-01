From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] install zeek plugins
Date: Fri, 01 May 2020 05:29:52 +0000
Message-ID: <86435.patch.3904f36dfd8f@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435/commits/3904f36dfd8f3182b83914d57a6d52d76fada3fa
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/install_plugin.nix    | 21 +++++++++++
 .../networking/ids/zeek/zeek-plguin.json      | 29 +++++++++++++++
 .../networking/ids/zeek/zeek-plugin.json      | 36 +++++++++++++++++++
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/applications/networking/ids/zeek/install_plugin.nix
 create mode 100644 pkgs/applications/networking/ids/zeek/zeek-plguin.json
 create mode 100644 pkgs/applications/networking/ids/zeek/zeek-plugin.json

diff --git a/pkgs/applications/networking/ids/zeek/install_plugin.nix b/pkgs/applications/networking/ids/zeek/install_plugin.nix
new file mode 100644
index 000000000000..1c5f53af1845
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/install_plugin.nix
@@ -0,0 +1,21 @@
+{ }:
+''
+
+install_plugin(){
+    name=$1
+    path=$2
+    version=$3
+    mkdir -p /build/$1
+    cp -r $2/* /build/$1/
+    cd /build/$name/
+    if [ $name == 'metron-bro-plugin-kafka' ] || [ $name == 'asd' ]; then
+        ./configure --bro-dist=/build/zeek-$3
+        make -j4 && make install
+    else
+         ./configure --zeek-dist=/build/zeek-$3
+        make -j4 && make install
+    fi
+}
+install_plugin $1 $2 $3
+
+''
diff --git a/pkgs/applications/networking/ids/zeek/zeek-plguin.json b/pkgs/applications/networking/ids/zeek/zeek-plguin.json
new file mode 100644
index 000000000000..a2e80235254a
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/zeek-plguin.json
@@ -0,0 +1,29 @@
+{
+    "IRC-Behavioral-Analysis": {
+        "owner": "GTrunSec",
+        "repo": "IRC-Behavioral-Analysis",
+        "rev": "3b2ec64f1f235f75cef0b4e79707b3ca9863abb3",
+        "sha256": "1xbksahi9a2g9gcwzc4k1bg488lc3mygs91x1sdjzn2w7229cvvc"
+    },
+
+    "metron-bro-plugin-kafka": {
+        "owner": "apache",
+        "repo": "metron-bro-plugin-kafka",
+        "rev": "9f2cb11c10722ee19eb57d213bb4af180ea4f12b",
+        "sha256": "1xbksahi9a2g9gcwzc4k1bg488lc3mygs91x1sdjzn2w7229cvvf"
+    },
+
+    "IRC-Zeek-package": {
+        "owner": "stratosphereips",
+        "repo": "IRC-Zeek-package",
+        "rev": "57310d1dc0340b547cf34d7179e629a15ce9253e",
+        "sha256": "08q21lmsc1hy3ihynsxjz26zwfl2da5k4dh8pw44b4wx426w3kqz"
+    },
+
+    "spl-spt": {
+        "owner": "GTrunSec",
+        "repo": "spl-spt",
+        "rev": "1e33d19c70e9827ccf3c1444c20c41f94d7abd25",
+        "sha256": "1vcgsxb0kd1mz7cyg3088sh67kd1wmkn3xmpyjsbygn0kfafzfx8"
+    }
+}
diff --git a/pkgs/applications/networking/ids/zeek/zeek-plugin.json b/pkgs/applications/networking/ids/zeek/zeek-plugin.json
new file mode 100644
index 000000000000..810f9e1ac7dc
--- /dev/null
+++ b/pkgs/applications/networking/ids/zeek/zeek-plugin.json
@@ -0,0 +1,36 @@
+{
+    "zeek-postgresql": {
+        "owner": "0xxon",
+        "repo": "zeek-postgresql",
+        "rev": "fb72b41140094ec8795cd7aaecbb3997c28ff202",
+        "sha256": "1r6nxxkpcb8d8mxm5nafvaixclll1xfslnzqhadl89kzvy4z6z00"
+    },
+
+    "IRC-Behavioral-Analysis": {
+        "owner": "GTrunSec",
+        "repo": "IRC-Behavioral-Analysis",
+        "rev": "3b2ec64f1f235f75cef0b4e79707b3ca9863abb3",
+        "sha256": "1xbksahi9a2g9gcwzc4k1bg488lc3mygs91x1sdjzn2w7229cvvc"
+    },
+
+    "metron-bro-plugin-kafka": {
+        "owner": "apache",
+        "repo": "metron-bro-plugin-kafka",
+        "rev": "9f2cb11c10722ee19eb57d213bb4af180ea4f12b",
+        "sha256": "08syll906qy0svfpmrmc3zm52xvdm7wbd3p517lmj8zbw06vra7j"
+    },
+
+    "IRC-Zeek-package": {
+        "owner": "stratosphereips",
+        "repo": "IRC-Zeek-package",
+        "rev": "57310d1dc0340b547cf34d7179e629a15ce9253e",
+        "sha256": "08q21lmsc1hy3ihynsxjz26zwfl2da5k4dh8pw44b4wx426w3kqz"
+    },
+
+    "spl-spt": {
+        "owner": "GTrunSec",
+        "repo": "spl-spt",
+        "rev": "1e33d19c70e9827ccf3c1444c20c41f94d7abd25",
+        "sha256": "1vcgsxb0kd1mz7cyg3088sh67kd1wmkn3xmpyjsbygn0kfafzfx8"
+    }
+}
