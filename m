From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.setuptools_scm_18: disable for isPy35
Date: Thu, 14 Apr 2016 10:05:30 +0000
Message-ID: <14684.patch.6643d18dacc8@nixpkgs.nixlore.dev>
In-Reply-To: <14684@nixpkgs.nixlore.dev>
References: <14684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14684/commits/6643d18dacc88907aa026eb0bdb9eafaffe9d247
X-GitHub-Login: edugomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50c2051c084e..a8cdda5282d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19705,6 +19705,9 @@ in modules // {
   setuptools_scm_18 = self.setuptools_scm.override rec {
     name = "setuptools_scm-${version}";
     version = "1.8.0";
+    
+    # tests fail: ImportError: cannot import name 'find_files'
+    disabled = isPy35;
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/s/setuptools_scm/${name}.tar.bz2";
