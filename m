From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: fix dependency requirement
Date: Wed, 23 Aug 2017 16:00:45 +0000
Message-ID: <28511.patch.c06f3abb72b6@nixpkgs.nixlore.dev>
In-Reply-To: <28511@nixpkgs.nixlore.dev>
References: <28511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28511/commits/c06f3abb72b67962baf60692e2b238e1425eeed4
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mitmproxy/default.nix   |  2 ++
 pkgs/tools/networking/mitmproxy/tornado.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/networking/mitmproxy/tornado.patch

diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
index 7d36b6b4ac77..35c0e17633bf 100644
--- a/pkgs/tools/networking/mitmproxy/default.nix
+++ b/pkgs/tools/networking/mitmproxy/default.nix
@@ -19,6 +19,8 @@ python3Packages.buildPythonPackage rec {
       url = "https://patch-diff.githubusercontent.com/raw/mitmproxy/mitmproxy/pull/2252.patch";
       sha256 = "1smld21df79249qbh412w8gi2agcf4zjhxnlawy19yjl1fk2h67c";
     })
+    # Bump tornado dependency
+    ./tornado.patch
   ];
 
   propagatedBuildInputs = with python3Packages; [
diff --git a/pkgs/tools/networking/mitmproxy/tornado.patch b/pkgs/tools/networking/mitmproxy/tornado.patch
new file mode 100644
index 000000000000..b5a3cbcae89c
--- /dev/null
+++ b/pkgs/tools/networking/mitmproxy/tornado.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index b95d6829..4411c7f9 100644
+--- a/setup.py
++++ b/setup.py
+@@ -78,7 +78,7 @@ setup(
+         "pyperclip>=1.5.22, <1.6",
+         "requests>=2.9.1, <3",
+         "ruamel.yaml>=0.13.2, <0.14",
+-        "tornado>=4.3, <4.5",
++        "tornado>=4.3, <4.6",
+         "urwid>=1.3.1, <1.4",
+         "watchdog>=0.8.3, <0.9",
+         "brotlipy>=0.5.1, <0.7",
