From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Added the traits Python package.
Date: Thu, 09 Oct 2014 07:08:28 +0000
Message-ID: <4430.patch.8472cc92b62a@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/8472cc92b62ab077f8788a347205e63ae0eba20b
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dcaf87666184..74dee2c50442 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9499,6 +9499,18 @@ let
   };
 
 
+  traits = buildPythonPackage {
+    name = "traits";
+    version = "4.5.0";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/t/traits/traits-4.5.0.tar.gz";
+      md5 = "3ad558eebaedc63c29c80183c0371d2f";
+    };
+    buildInputs = [ numpy ];
+    propagatedBuildInputs = [ numpy ];
+  };
+
+
   transaction = buildPythonPackage rec {
     name = "transaction-${version}";
     version = "1.4.3";
