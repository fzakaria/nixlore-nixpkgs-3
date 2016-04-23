From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] pythonPackages.bokeh: fix build
Date: Sat, 23 Apr 2016 14:51:33 +0000
Message-ID: <14927.patch.fd0ebc8454af@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/fd0ebc8454af126c92ac0ab84dea0509d229b870
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb986e632e69..22e63ed96183 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2405,18 +2405,23 @@ in modules // {
       markdown
       pyyaml
       pyzmq
-      tornado
+      tornado_4_3
       colorama
       ]
       ++ optionals ( isPy26 ) [ argparse ]
       ++ optionals ( !isPy3k && !isPyPy ) [ websocket_client ]
-      ++ optionals ( !isPyPy ) [ numpy pandas greenlet ];
+      ++ optionals ( !isPyPy ) [ numpy pandas greenlet ]
+      ++ optionals ( !isPy3k) [ futures ];
 
     meta = {
       description = "Statistical and novel interactive HTML plots for Python";
       homepage = "http://github.com/bokeh/bokeh";
       license = licenses.bsd3;
     };
+
+    # Tests are not included
+    doCheck = false;
+
   };
 
   boto = buildPythonPackage rec {
