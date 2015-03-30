From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add: cmatrix, enter the matrix
Date: Mon, 30 Mar 2015 08:02:56 +0000
Message-ID: <7080.patch.775c14f7fc43@nixpkgs.nixlore.dev>
In-Reply-To: <7080@nixpkgs.nixlore.dev>
References: <7080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7080/commits/775c14f7fc436571bf74869658f445f99e763822
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cmatrix/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/misc/cmatrix/default.nix

diff --git a/pkgs/applications/misc/cmatrix/default.nix b/pkgs/applications/misc/cmatrix/default.nix
new file mode 100644
index 000000000000..70bda7e78277
--- /dev/null
+++ b/pkgs/applications/misc/cmatrix/default.nix
@@ -0,0 +1,20 @@
+{stdenv, fetchurl, ncurses}:
+
+stdenv.mkDerivation rec {
+  name = "cmatrix-${version}";
+  version = "1.2a";
+
+  src = fetchurl {
+    url = "http://www.asty.org/cmatrix/dist/cmatrix-${version}.tar.gz";
+    md5 = "ebfb5733104a258173a9ccf2669968a1";
+  };
+
+  buildInputs = [ ncurses ];
+
+  meta = with stdenv.lib; {
+    description = "A curses-based scrolling 'Matrix'-like screen";
+    homepage = "http://www.asty.org/cmatrix/";
+    maintainers = with maintainers; [ jb55 ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09d620c3823a..646b98b76e28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1021,6 +1021,8 @@ let
 
   cloogppl = callPackage ../development/libraries/cloog-ppl { };
 
+  cmatrix = callPackage ../applications/misc/cmatrix { };
+
   convmv = callPackage ../tools/misc/convmv { };
 
   cool-retro-term = callPackage ../applications/misc/cool-retro-term { };
