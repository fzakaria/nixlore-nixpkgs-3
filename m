From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python-ttfquery: init at 1.0.5
Date: Fri, 31 Jul 2015 10:15:59 +0000
Message-ID: <9064.patch.6e802ae64934@nixpkgs.nixlore.dev>
In-Reply-To: <9064@nixpkgs.nixlore.dev>
References: <9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9064/commits/6e802ae6493454cc4c360c59c530ee1b2241eca8
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a dependency of vpython, http://vpython.org/.
---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3de83d74f972..8617a81d0798 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13586,6 +13586,28 @@ let
    };
 
 
+  ttfquery = buildPythonPackage rec {
+    name = "ttfquery-${version}";
+    version = "1.0.5";
+
+    disabled = isPy3k;
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/T/TTFQuery/TTFQuery-${version}.tar.gz";
+      sha256 = "0kbymjlxj0wmhsj3ckj84k8qcm53ivg2g7w1852pbqiyj1lx7f6m";
+    };
+
+    #propagatedBuildInputs = with pythonPackages; [  ];
+
+    meta = with stdenv.lib; {
+      description = "FontTools-based package for querying system fonts";
+      homepage = http://ttfquery.sourceforge.net/;
+      #license = unknown;
+      maintainers = [ maintainers.bjornfor ];
+    };
+  };
+
+
   turses = buildPythonPackage (rec {
     name = "turses-0.2.23";
 
