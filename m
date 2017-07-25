From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowman: init at 2017-07-22
Date: Tue, 25 Jul 2017 14:56:28 +0000
Message-ID: <27641.patch.143e70554554@nixpkgs.nixlore.dev>
In-Reply-To: <27641@nixpkgs.nixlore.dev>
References: <27641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27641/commits/143e70554554620b392761942fbe553c27dd8dac
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/snowman/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/snowman/default.nix

diff --git a/pkgs/development/tools/analysis/snowman/default.nix b/pkgs/development/tools/analysis/snowman/default.nix
new file mode 100644
index 000000000000..f21e9bba3f7f
--- /dev/null
+++ b/pkgs/development/tools/analysis/snowman/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, cmake, boost, qt4 ? null, qtbase ? null }:
+
+# Only one qt
+assert qt4 != null -> qtbase == null;
+assert qtbase != null -> qt4 == null;
+
+stdenv.mkDerivation rec {
+  name = "snowman-${version}";
+  version = "2017-07-22";
+
+  src = fetchFromGitHub {
+    owner = "yegord";
+    repo = "snowman";
+    rev = "6c4d9cceb56bf2fd0f650313131a2240579d1bea";
+    sha256 = "1d0abh0fg637jksk7nl4yl54b4cadinj93qqvsm138zyx7h57xqf";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost qt4 qtbase ];
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/src
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Native code to C/C++ decompiler";
+    homepage = "http://derevenets.com/";
+
+    # https://github.com/yegord/snowman/blob/master/doc/licenses.asciidoc
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 110b79fce59e..0ffe88ffd899 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7229,6 +7229,10 @@ with pkgs;
 
   smc = callPackage ../tools/misc/smc { };
 
+  snowman_qt4 = callPackage ../development/tools/analysis/snowman { };
+  snowman_qt5 = qt5.callPackage ../development/tools/analysis/snowman { qt4 = null; };
+  snowman = snowman_qt5;
+
   sparse = callPackage ../development/tools/analysis/sparse { };
 
   speedtest-cli = callPackage ../tools/networking/speedtest-cli { };
