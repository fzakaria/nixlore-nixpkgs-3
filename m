From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python bokeh: init at 0.10.0
Date: Sat, 29 Aug 2015 11:24:42 +0000
Message-ID: <9520.patch.ccb3eb13d948@nixpkgs.nixlore.dev>
In-Reply-To: <9520@nixpkgs.nixlore.dev>
References: <9520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9520/commits/ccb3eb13d948963f0d24e8c84883fc83f60fc353
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c9a6698f1d..e4ff24af3d5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1583,6 +1583,44 @@ let
      };
    };
 
+  bokeh = buildPythonPackage rec {
+    name = "bokeh-${version}";
+    version = "0.10.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/b/bokeh/${name}.tar.gz";
+      sha256 = "2d8bd8c98e2f62b2a28328d3cc95bfbe257742fa7efc9c382b4c8ae4a141df14";
+    };
+
+    disabled = isPyPy;
+
+    propagatedBuildInputs = with self; [
+      flask
+      jinja2
+      markupsafe
+      werkzeug
+      itsdangerous
+      dateutil
+      requests
+      six
+      pygments
+      pystache
+      markdown
+      pyyaml
+      pyzmq
+      tornado
+      colorama
+      ]
+      ++ optionals ( isPy26 ) [ argparse ]
+      ++ optionals ( !isPy3k && !isPyPy ) [ websocket_client ]
+      ++ optionals ( !isPyPy ) [ numpy pandas greenlet ];
+
+    meta = {
+      description = "Statistical and novel interactive HTML plots for Python";
+      homepage = "http://github.com/bokeh/bokeh";
+      license = licenses.bsd3;
+    };
+  };
 
   boto = buildPythonPackage rec {
     name = "boto-${version}";
