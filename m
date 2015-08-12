From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mps-youtube: init att 0.2.5-2
Date: Wed, 12 Aug 2015 03:04:40 +0000
Message-ID: <9211.patch.b55fe8c286ad@nixpkgs.nixlore.dev>
In-Reply-To: <9211@nixpkgs.nixlore.dev>
References: <9211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9211/commits/b55fe8c286adf520bbc5abe8d96d995370f6f093
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  1 +
 pkgs/top-level/python-packages.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7889e5c334d8..0b622239709f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15103,6 +15103,7 @@ let
 
   mg = callPackage ../applications/editors/mg { };
 
+  mps-youtube = python3Packages.mps-youtube;
 
   # Attributes for backward compatibility.
   adobeReader = adobe-reader;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd91cd41c38f..410da8289bf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16732,6 +16732,35 @@ let
     };
   };
 
+  pafy = buildPythonPackage rec {
+    version = "0.3.74";
+    name = "pafy-${version}";
+    disabled = (!isPy3k);
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pafy/pafy-${version}.tar.gz";
+      sha256 = "03jblmvwzpqms71jxkwcd9agw04l617g4l5cqshkp3x5g6arzn6w";
+    };
+
+    propagatedBuildInputs = [ pkgs.youtube-dl self.urllib3 ];
+
+    # no tests in tarball
+    doCheck = false;
+  };
+
+  mps-youtube = buildPythonPackage rec {
+    name = "mps-youtube";
+    version = "0.2.5-2";
+    disabled = (!isPy3k);
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/m/mps-youtube/mps-youtube-${version}.tar.gz";
+      sha256 = "1vvl4jh2aiv91krq71n56pfyyn50wyfsb8i98k340jhp91bpmzqk";
+    };
+
+    propagatedBuildInputs = [ self.pafy pkgs.mpv ];
+  };
+
   poezio = buildPythonPackage rec {
     name = "poezio-${version}";
     version = "0.8.1";
