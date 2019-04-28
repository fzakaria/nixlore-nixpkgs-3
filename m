From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monaco: init at unstable-2012-06-03
Date: Sun, 28 Apr 2019 08:31:02 +0000
Message-ID: <60359.patch.ed4fdd317d5a@nixpkgs.nixlore.dev>
In-Reply-To: <60359@nixpkgs.nixlore.dev>
References: <60359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60359/commits/ed4fdd317d5abf1cbc2a9a7362003d84351c413c
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/monaco/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/data/fonts/monaco/default.nix

diff --git a/pkgs/data/fonts/monaco/default.nix b/pkgs/data/fonts/monaco/default.nix
new file mode 100644
index 000000000000..4bd447171572
--- /dev/null
+++ b/pkgs/data/fonts/monaco/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "monaco";
+  version = "unstable-2012-06-03";
+
+  src = fetchFromGitHub {
+    owner = "todylu";
+    repo = "monaco.ttf";
+    rev = "d258639b562cab674da79e9e3316998e709e8960";
+    sha256 = "0kdnn01gb08j0cdmnv8l7xym8fm7mz2jpwk3yvihbmq92pq0hjb9";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/monaco
+    cp -v $( find . -name '*.ttf') $out/share/fonts/monaco
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/todylu/monaco.ttf;
+    description = "A monospaced sans-serif typeface by Apple Inc";
+    license = licenses.unfree;
+    platforms = platforms.all;
+    maintainers = [ maintainers.linarcx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c048f4431612..1e402916fcf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3934,6 +3934,8 @@ in
 
   mmv = callPackage ../tools/misc/mmv { };
 
+  monaco = callPackage ../data/fonts/monaco {};
+
   most = callPackage ../tools/misc/most { };
 
   motion = callPackage ../applications/video/motion { };
