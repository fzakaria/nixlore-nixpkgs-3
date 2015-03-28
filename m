From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'cpulimit'.
Date: Sat, 28 Mar 2015 10:12:42 +0000
Message-ID: <7043.patch.a1689c951c60@nixpkgs.nixlore.dev>
In-Reply-To: <7043@nixpkgs.nixlore.dev>
References: <7043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7043/commits/a1689c951c605986bc3a1a9451f15e7374084fb6
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cpulimit/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/cpulimit/default.nix

diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
new file mode 100644
index 000000000000..490d97cff2e9
--- /dev/null
+++ b/pkgs/tools/misc/cpulimit/default.nix
@@ -0,0 +1,26 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  name = "cpulimit-${version}";
+  version = "2.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/limitcpu/${name}.tar.gz";
+    sha256 = "1r19rk2cbyfmgwh3l445fxkn1bmkzyi69dg5dbx4b4mbqjjxlr1z";
+  };
+
+  buildFlags = with stdenv;
+    if isDarwin then "osx"
+    else if isFreeBSD then "freebsd"
+    else "cpulimit";
+
+  installFlags = "PREFIX=$(out)";
+
+  meta = with stdenv.lib; {
+    homepage = "http://limitcpu.sourceforge.net/";
+    description = "A tool to throttle the CPU usage of programs";
+    platforms = with platforms; [linux freebsd darwin];
+    license = licenses.gpl2;
+    maintainer = [maintainers.rycee];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e7ef6a47980..ec9b66586d10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -733,6 +733,8 @@ let
     flex = flex_2_5_35;
   };
 
+  cpulimit = callPackage ../tools/misc/cpulimit { };
+
   crawlTiles = callPackage ../games/crawl { };
 
   crawl = callPackage ../games/crawl {
