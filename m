From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add package.json
Date: Thu, 22 Feb 2018 13:04:22 +0000
Message-ID: <35334.patch.36e5d73f250e@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334/commits/36e5d73f250eb5b4753d793cb72bca7081fd5fb9
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/patchwork/default.nix  |  1 +
 .../instant-messengers/patchwork/package.json | 69 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/patchwork/package.json

diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
index 94dd79146521..7939800c64b2 100644
--- a/pkgs/applications/networking/instant-messengers/patchwork/default.nix
+++ b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
@@ -23,6 +23,7 @@ let
   patchwork = mkYarnPackage {
     name = "patchwork-${version}";
     src = patchworkSource;
+    packageJSON = ./package.json;
     yarnLock = ./yarn.lock;
     yarnNix = ./yarn.nix;
     pkgConfig = {
diff --git a/pkgs/applications/networking/instant-messengers/patchwork/package.json b/pkgs/applications/networking/instant-messengers/patchwork/package.json
new file mode 100644
index 000000000000..1858f3531b1f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/patchwork/package.json
@@ -0,0 +1,69 @@
+{
+  "name": "ssb-patchwork",
+  "productName": "Patchwork",
+  "version": "3.2.0",
+  "description": "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB).",
+  "main": "index.js",
+  "scripts": {
+    "test": "echo \"Error: no test specified\" && exit 1",
+    "start": "electron index.js",
+    "postinstall": "npm run rebuild",
+    "rebuild": "npm rebuild --runtime=electron --target=1.4.3 --abi=50 --disturl=https://atom.io/download/atom-shell"
+  },
+  "author": "Secure Scuttlebutt Consortium",
+  "license": "GPL",
+  "dependencies": {
+    "atomic-file": "^0.1.0",
+    "bulk-require": "^1.0.0",
+    "catch-links": "^2.0.1",
+    "compare-version": "^0.1.2",
+    "data-uri-to-buffer": "0.0.4",
+    "deep-equal": "^1.0.1",
+    "depject": "^3.2.0",
+    "depnest": "^1.0.2",
+    "electron-default-menu": "~1.0.0",
+    "electron-spellchecker": "^1.0.4",
+    "graphmitter": "^1.6.3",
+    "has-network": "0.0.0",
+    "insert-css": "~1.0.0",
+    "is-visible": "^2.1.1",
+    "level": "~1.4.0",
+    "level-memview": "0.0.0",
+    "map-filter-reduce": "~3.0.3",
+    "micro-css": "^2.0.0",
+    "mutant": "^3.18.0",
+    "mutant-pull-reduce": "^1.1.0",
+    "non-private-ip": "^1.4.1",
+    "on-change-network": "0.0.2",
+    "on-wakeup": "^1.0.1",
+    "patchcore": "~0.4.1",
+    "prebuild": "github:mmckegg/prebuild#use-npm-conf",
+    "pull-abortable": "^4.1.0",
+    "pull-defer": "^0.2.2",
+    "pull-file": "~1.0.0",
+    "pull-identify-filetype": "^1.1.0",
+    "pull-next": "0.0.2",
+    "pull-notify": "^0.1.1",
+    "pull-pause": "0.0.0",
+    "pull-ping": "^2.0.2",
+    "pull-pushable": "^2.0.1",
+    "pull-scroll": "github:mmckegg/pull-scroll#0fddc085fc82cfce9f3ccfd4096fce99843a1e51",
+    "pull-stream": "~3.4.5",
+    "scuttlebot": "^9.4.4",
+    "sorted-array-functions": "~1.0.0",
+    "ssb-avatar": "^0.2.0",
+    "ssb-blobs": "~0.1.7",
+    "ssb-keys": "~7.0.0",
+    "ssb-mentions": "^0.1.1",
+    "ssb-msgs": "^5.2.0",
+    "ssb-query": "~0.1.1",
+    "ssb-ref": "~2.6.2",
+    "ssb-sort": "^1.0.0",
+    "statistics": "^3.3.0",
+    "suggest-box": "^2.2.3",
+    "text-node-searcher": "^1.1.1"
+  },
+  "devDependencies": {
+    "electron": "~1.4.4"
+  }
+}
