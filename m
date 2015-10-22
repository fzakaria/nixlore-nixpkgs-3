From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-librosa: init at 0.4.0
Date: Thu, 22 Oct 2015 17:44:48 +0000
Message-ID: <10544.patch.cb6cf3443194@nixpkgs.nixlore.dev>
In-Reply-To: <10544@nixpkgs.nixlore.dev>
References: <10544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10544/commits/cb6cf34431945129818c55526de2701f864cde5c
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 617230302c99..a3f60c1c00ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4912,6 +4912,24 @@ let
   };
 
 
+
+  librosa = buildPythonPackage rec {
+    name = "librosa-${version}";
+    version = "0.4.0";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/l/librosa/librosa-0.4.0.tar.gz";
+      md5 = "8149a70a5a5783c3cceeb69de3e07458";
+    };
+
+    buildInputs = with self; with pkgs;
+      [ ];
+
+    propagatedBuildInputs = with self;
+      [ joblib matplotlib six scikitlearn decorator audioread samplerate ];
+
+  };
+
+
   joblib = buildPythonPackage rec {
     name = "joblib-${version}";
     version = "0.9.0b4";
