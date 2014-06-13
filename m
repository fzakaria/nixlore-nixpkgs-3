From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Working on a package for nitrogen.
Date: Fri, 13 Jun 2014 18:13:20 +0000
Message-ID: <2931.patch.93ea13874cd2@nixpkgs.nixlore.dev>
In-Reply-To: <2931@nixpkgs.nixlore.dev>
References: <2931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2931/commits/93ea13874cd2570aa52e443dc03113ee5d57fe77
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/nitrogen/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/tools/X11/nitrogen/default.nix

diff --git a/pkgs/tools/X11/nitrogen/default.nix b/pkgs/tools/X11/nitrogen/default.nix
new file mode 100644
index 000000000000..e9e6587179af
--- /dev/null
+++ b/pkgs/tools/X11/nitrogen/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchurl, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "nitrogen-1.5.2";
+
+  src = fetchurl {
+    url = "http://projects.l3ib.org/nitrogen/files/nitrogen-1.5.2.tar.gz";
+    sha256 = "60a2437ce6a6c0ba44505fc8066c1973140d4bb48e1e5649f525c7b0b8bf9fd2";
+  };
+
+  meta = {
+    description = "A background browser and setter for X windows";
+    homepage = http://projects.l3ib.org/nitrogen/;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
