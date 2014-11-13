From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeromq: renamed package from zmq
Date: Thu, 13 Nov 2014 23:04:08 +0000
Message-ID: <4982.patch.ec3e96683a97@nixpkgs.nixlore.dev>
In-Reply-To: <4982@nixpkgs.nixlore.dev>
References: <4982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4982/commits/ec3e96683a970bc2cdd0d8b06d7a9a858005d819
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zeromq/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/servers/zmq/default.nix    | 29 -----------------------------
 pkgs/top-level/all-packages.nix |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/servers/zeromq/default.nix
 delete mode 100644 pkgs/servers/zmq/default.nix

diff --git a/pkgs/servers/zeromq/default.nix b/pkgs/servers/zeromq/default.nix
new file mode 100644
index 000000000000..15d453321fb9
--- /dev/null
+++ b/pkgs/servers/zeromq/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "zeromq";
+  version = "4.1.0-rc1";
+
+  src = fetchurl {
+    url = "http://download.zeromq.org/${name}-${version}.tar.gz";
+    sha256 = "e8e6325abe2ede0a9fb3d1abbe425d8a7911f6ac283652ee49b36afbb0164d60";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "0MQ is a lightweight messaging kernel";
+    longDescription = ''
+      The 0MQ lightweight messaging kernel is a library which extends
+      the standard socket interfaces with features traditionally provided
+      by specialised messaging middleware products. 0MQ sockets provide
+      an abstraction of asynchronous message queues, multiple messaging patterns,
+      message filtering (subscriptions), seamless access to multiple transport protocols
+      and more.
+    '';
+    homepage = http://zeromq.org/;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.gavin ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/zmq/default.nix b/pkgs/servers/zmq/default.nix
deleted file mode 100644
index 15d453321fb9..000000000000
--- a/pkgs/servers/zmq/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "zeromq";
-  version = "4.1.0-rc1";
-
-  src = fetchurl {
-    url = "http://download.zeromq.org/${name}-${version}.tar.gz";
-    sha256 = "e8e6325abe2ede0a9fb3d1abbe425d8a7911f6ac283652ee49b36afbb0164d60";
-  };
-
-  doCheck = true;
-
-  meta = {
-    description = "0MQ is a lightweight messaging kernel";
-    longDescription = ''
-      The 0MQ lightweight messaging kernel is a library which extends
-      the standard socket interfaces with features traditionally provided
-      by specialised messaging middleware products. 0MQ sockets provide
-      an abstraction of asynchronous message queues, multiple messaging patterns,
-      message filtering (subscriptions), seamless access to multiple transport protocols
-      and more.
-    '';
-    homepage = http://zeromq.org/;
-    license = stdenv.lib.licenses.gpl3;
-    maintainers = [ stdenv.lib.maintainers.gavin ];
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83a41d1b7bdb..29d66b1958d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7843,7 +7843,7 @@ let
 
   zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
   zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
-  zmq = callPackage ../servers/zmq/default.nix { };
+  zmq = callPackage ../servers/zeromq/default.nix { };
 
 
   ### OS-SPECIFIC
