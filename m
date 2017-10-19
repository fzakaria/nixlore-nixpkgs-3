From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.fontconfig: init at 0.5.1
Date: Thu, 19 Oct 2017 10:34:10 +0000
Message-ID: <30576.patch.752398953c9a@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576/commits/752398953c9acc1b5b8c5c786d493d9ba7c5e05f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e8c4add1677..5fa397d136e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5538,6 +5538,24 @@ in {
     };
   };
 
+  fontconfig = buildPythonPackage rec {
+    name = "Python-fontconfig-0.5.1";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/P/Python-fontconfig/${name}.tar.gz";
+      sha256 = "154rfd0ygcbj9y8m32n537b457yijpfx9dvmf76vi0rg4ikf7kxp";
+    };
+
+    propagatedBuildInputs = with self; [ pkgs.fontconfig ];
+
+    meta = {
+      homepage = https://github.com/Vayn/python-fontconfig;
+      description = "Python binding for Fontconfig";
+      license = stdenv.lib.licenses.gpl3;
+      maintainers = with maintainers; [ gnidorah ];
+    };
+  };
+
   frozendict = buildPythonPackage rec {
     name = "frozendict-0.5";
 
