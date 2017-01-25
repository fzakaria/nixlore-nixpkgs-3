From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] pythonPackages.pyphen: init -> 0.9.4
Date: Wed, 25 Jan 2017 21:58:15 +0000
Message-ID: <22147.patch.c78ca9156023@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/c78ca915602330ec776b9c0e84e795070fb6abc8
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6042f96b809c..fe475ac1f77e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15513,6 +15513,23 @@ in {
     };
   };
 
+  pyphen = self.buildPythonPackage rec {
+    pname = "Pyphen";
+    version = "0.9.4";
+    name = "${pname}-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/P/${pname}/${name}.tar.gz";
+      sha256 = "1mqb5jrigxipxzp1d8nbwkq0cfjw77pnn6hc4mp1yd2mn059mymb";
+    };
+
+    meta = {
+      description = "Hyphenate text using existing Hunspell hyphenation dictionaries";
+      homepage = https://github.com/Kozea/Pyphen;
+      license = licenses.gpl2Plus;
+    };
+  };
+
   monotonic = buildPythonPackage rec {
     name = "monotonic-0.4";
 
