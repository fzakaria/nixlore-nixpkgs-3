From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python CommonMark: init at 0.5.4
Date: Thu, 26 Nov 2015 19:08:05 +0000
Message-ID: <11289.patch.f5b5c31d75ed@nixpkgs.nixlore.dev>
In-Reply-To: <11289@nixpkgs.nixlore.dev>
References: <11289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11289/commits/f5b5c31d75ed35d02b14d2d48fcb44a1e081ae8f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 351f8626d44a..79ddaebf6218 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2344,6 +2344,23 @@ let
   };
 
 
+  CommonMark = buildPythonPackage rec {
+    name = "CommonMark-${version}";
+    version = "0.5.4";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/C/CommonMark/${name}.tar.gz";
+      sha256 = "34d73ec8085923c023930dfc0bcd1c4286e28a2a82de094bb72fabcc0281cbe5";
+    };
+
+    meta = {
+      description = "Python parser for the CommonMark Markdown spec";
+      homepage = https://github.com/rolandshoemaker/CommonMark-py;
+      license = licenses.bsd3;
+    };
+  };
+
+
   coilmq = buildPythonPackage (rec {
     name = "coilmq-0.6.1";
 
