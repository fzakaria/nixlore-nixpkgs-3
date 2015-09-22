From: "Martin Klepsch" <martinklepsch@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add fuzzyfinder package
Date: Tue, 22 Sep 2015 22:01:54 +0000
Message-ID: <10007.patch.6ee7685adc16@nixpkgs.nixlore.dev>
In-Reply-To: <10007@nixpkgs.nixlore.dev>
References: <10007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10007/commits/6ee7685adc166ff50a71178578b78f16b3a7cbf9
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58ef3018fc4b..fd9df3a202c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3596,6 +3596,22 @@ let
     };
   };
 
+  fuzzyfinder = buildPythonPackage rec {
+    name = "fuzzyfinder-1.0.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/f/fuzzyfinder/fuzzyfinder-1.0.0.tar.gz";
+      md5 = "c76fac258987760c9e59d077bc699a06";
+    };
+
+    meta = {
+      description = "Fuzzy Finder implemented in Python.";
+      homepage = https://github.com/amjith/fuzzyfinder;
+      license = licenses.bsd3;
+      platforms = platforms.unix;
+    };
+  };
+
   singledispatch = buildPythonPackage rec {
     name = "singledispatch-3.4.0.3";
 
