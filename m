From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sphinx_guzzle_theme: init at 0.7.11
Date: Wed, 11 Oct 2017 23:10:06 +0000
Message-ID: <30334.patch.f304963f6e6f@nixpkgs.nixlore.dev>
In-Reply-To: <30334@nixpkgs.nixlore.dev>
References: <30334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30334/commits/f304963f6e6fefc1548d3578a8ecd78e3eb51509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds sphinx_guzzle_theme, which is used for sphinx documentation in
various projects, including BorgBackup.
---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ddd851d3719c..7a843fc26ec8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20554,6 +20554,26 @@ in {
     };
   });
 
+  sphinx_guzzle_theme = buildPythonPackage (rec {
+    version = "0.7.11";
+    name = "sphinx_guzzle_theme-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/guzzle/guzzle_sphinx_theme/archive/${version}.tar.gz";
+      sha256 = "f5f0e3d541c09ace912e0fa75dafd46f5a54314a929913c7de9709e677d5aa09";
+    };
+
+    buildInputs = with self; [ sphinx ];
+
+    meta = with stdenv.lib; {
+      description = "Sphinx theme used by Guzzle: http://guzzlephp.org";
+      homepage = https://github.com/guzzle/guzzle_sphinx_theme/;
+      license = licenses.mit;
+      maintainers = with maintainers; [ flokli ];
+      platforms = platforms.unix;
+    };
+  });
+
   sphinx-testing = callPackage ../development/python-modules/sphinx-testing { };
 
   sphinxcontrib-blockdiag = buildPythonPackage (rec {
