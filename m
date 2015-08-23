From: "Phil Scott" <me@philscotted.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scanmem: init at 0.15.2
Date: Sun, 23 Aug 2015 08:05:18 +0000
Message-ID: <9403.patch.4cc31929c59d@nixpkgs.nixlore.dev>
In-Reply-To: <9403@nixpkgs.nixlore.dev>
References: <9403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9403/commits/4cc31929c59da4107771ab82db3c0d6b1ff900fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/scanmem/default.nix  | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/scanmem/default.nix

diff --git a/pkgs/tools/scanmem/default.nix b/pkgs/tools/scanmem/default.nix
new file mode 100644
index 000000000000..e3747e85b9e8
--- /dev/null
+++ b/pkgs/tools/scanmem/default.nix
@@ -0,0 +1,22 @@
+{stdenv, autoconf, automake, intltool, libtool, fetchFromGitHub, readline}:
+
+stdenv.mkDerivation rec {
+  version = "0.15.2";
+  name = "scanmem-${version}";
+  src = fetchFromGitHub {
+    owner  = "scanmem";
+    repo   = "scanmem";
+    rev    = "v${version}";
+    sha256 = "0f93ac5rycf46q60flab5nl7ksadjls13axijg5j5wy1yif0k094";
+  };
+  buildInputs = [ autoconf automake intltool libtool readline ];
+  preConfigure = ''
+    ./autogen.sh
+  '';
+  meta = {
+    homepage = "https://github.com/scanmem/scanmem";
+    description = "Memory scanner for finding and poking addresses in executing processes.";
+    maintainers = [ stdenv.lib.maintainers.chattered  ];
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c899b875400c..d714844ea157 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10141,6 +10141,8 @@ let
 
   sassc = callPackage ../development/tools/sassc { };
 
+  scanmem = callPackage ../tools/scanmem { };
+
   schedtool = callPackage ../os-specific/linux/schedtool { };
 
   sdparm = callPackage ../os-specific/linux/sdparm { };
