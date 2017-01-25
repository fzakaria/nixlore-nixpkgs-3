From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pythonPackages.gpp-import2: init -> 1.0.1
Date: Wed, 25 Jan 2017 21:58:18 +0000
Message-ID: <22147.patch.07ce6f4dd26d@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/07ce6f4dd26dc6d6daa992405ff289d9894ff963
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62c114df3e99..451bea85a104 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -30054,6 +30054,31 @@ EOF
     };
   };
 
+  ghp-import2 = buildPythonPackage rec {
+    pname = "ghp-import2";
+    version = "1.0.1";
+    name = "${pname}-${version}";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/g/ghp-import2/${name}.tar.gz";
+      sha256 = "0zvdr67f1gr21ygnahmagfxbn1r1yb2gyiii9fb44nvcn935iygx";
+    };
+
+    disabled = isPyPy;
+    buildInputs = [ pkgs.glibcLocales ];
+
+    LC_ALL="en_US.UTF-8";
+
+    # No tests available
+    doCheck = false;
+
+    meta = {
+      description = "A GitHub Pages import tool";
+      homepage = "https://github.com/ionelmc/python-ghp-import";
+      license = "Tumbolia Public License";
+      maintainers = with maintainers; [ ];
+    };
+  };
+
   typogrify = buildPythonPackage rec {
     name = "typogrify-2.0.7";
     src = pkgs.fetchurl {
