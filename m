From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'svtplay-dl'.
Date: Sat, 03 Jan 2015 19:13:17 +0000
Message-ID: <5557.patch.3c78e7a3e5f9@nixpkgs.nixlore.dev>
In-Reply-To: <5557@nixpkgs.nixlore.dev>
References: <5557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5557/commits/3c78e7a3e5f96cd5a3c5e32f030f31e1d8b12c4a
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/svtplay-dl/default.nix | 42 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/svtplay-dl/default.nix

diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
new file mode 100644
index 000000000000..60f012d01e20
--- /dev/null
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, makeWrapper, python, perl, zip
+, rtmpdump, nose, mock, pycrypto, substituteAll }:
+
+stdenv.mkDerivation rec {
+  name = "svtplay-dl-${version}";
+  version = "0.10.2014.12.26";
+
+  src = fetchurl {
+    url = "https://github.com/spaam/svtplay-dl/archive/${version}.tar.gz";
+    sha256 = "0zz57n4zjgj9wcbawwi8drqyxf7myhlz2x3a7vzc5ccaz66fl9ps";
+  };
+
+  pythonPaths = [ pycrypto ];
+  buildInputs = [ python perl nose mock rtmpdump makeWrapper ] ++ pythonPaths;
+  nativeBuildInputs = [ zip ];
+
+  postPatch = ''
+    substituteInPlace lib/svtplay_dl/fetcher/rtmp.py \
+      --replace '"rtmpdump"' '"${rtmpdump}/bin/rtmpdump"'
+
+    substituteInPlace run-tests.sh \
+      --replace 'PYTHONPATH=lib' 'PYTHONPATH=lib:$PYTHONPATH'
+  '';
+
+  makeFlags = "PREFIX=$(out) SYSCONFDIR=$(out)/etc PYTHON=${python}/bin/python";
+
+  postInstall = ''
+    wrapProgram "$out/bin/svtplay-dl" \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  doCheck = true;
+  checkPhase = "sh run-tests.sh -2";
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/spaam/svtplay-dl;
+    description = "Command-line tool to download videos from svtplay.se and other sites";
+    license = licenses.mit;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2e87913768a..6945e84e1acd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2500,6 +2500,10 @@ let
 
   svnfs = callPackage ../tools/filesystems/svnfs { };
 
+  svtplay-dl = callPackage ../tools/misc/svtplay-dl {
+    inherit (pythonPackages) nose mock;
+  };
+
   sysbench = callPackage ../development/tools/misc/sysbench {};
 
   system_config_printer = callPackage ../tools/misc/system-config-printer {
