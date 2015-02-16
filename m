From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mawk: initial package at 1.3.4-20141206
Date: Mon, 16 Feb 2015 23:59:04 +0000
Message-ID: <6377.patch.71ad26315184@nixpkgs.nixlore.dev>
In-Reply-To: <6377@nixpkgs.nixlore.dev>
References: <6377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6377/commits/71ad26315184c58b5397e5590114714954a3db75
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mawk/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/tools/text/mawk/default.nix

diff --git a/pkgs/tools/text/mawk/default.nix b/pkgs/tools/text/mawk/default.nix
new file mode 100644
index 000000000000..3337fa62a289
--- /dev/null
+++ b/pkgs/tools/text/mawk/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "mawk-1.3.4-20141206";
+
+  src = fetchurl {
+    url = "ftp://invisible-island.net/mawk/${name}.tgz";
+    sha256 = "1j49ffl8gpfaq99hkylf3fjiygq74w1kpfp8f52xbpx57vn9587g";
+  };
+
+  meta = with stdenv.lib;
+    { description = "Interpreter for the AWK Programming Language";
+      homepage = http://invisible-island.net/mawk/mawk.html;
+      license = licenses.gpl2;
+      maintainers = with maintainers; [ emery ];
+    };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4846cea0f67..5a2ce3022d36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1818,6 +1818,8 @@ let
 
   man_db = callPackage ../tools/misc/man-db { };
 
+  mawk = callPackage ../tools/text/mawk { };
+
   mbox = callPackage ../tools/security/mbox { };
 
   memtest86 = callPackage ../tools/misc/memtest86 { };
