From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manuskript: init at 0.3.0
Date: Thu, 11 Aug 2016 17:28:21 +0000
Message-ID: <17668.patch.4f812be509f2@nixpkgs.nixlore.dev>
In-Reply-To: <17668@nixpkgs.nixlore.dev>
References: <17668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17668/commits/4f812be509f2a6cb42133c97447f85714a52738a
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/manuskript/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/manuskript/default.nix

diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
new file mode 100644
index 000000000000..93813152a164
--- /dev/null
+++ b/pkgs/applications/editors/manuskript/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, zlib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  name = "manuskript";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    repo = name;
+    owner = "olivierkes";
+    rev = version;
+    sha256 = "0bqxc4a8kyi6xz1zs0dp85wxl9h4v8lzc6073bbcsn1zg4y59ys7";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.pyqt5
+    python3Packages.lxml
+    zlib
+  ];
+
+  buildPhase = '''';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -av * $out/
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "A open-source tool for writers";
+    homepage = http://www.theologeek.ch/manuskript;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.steveej ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79c331d8121..bbe93bf41065 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13295,6 +13295,8 @@ in
 
   linssid = qt5.callPackage ../applications/networking/linssid { };
 
+  manuskript = callPackage ../applications/editors/manuskript { };
+
   mi2ly = callPackage ../applications/audio/mi2ly {};
 
   praat = callPackage ../applications/audio/praat { };
