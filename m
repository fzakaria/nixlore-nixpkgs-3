From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pythonPackages.knack: init at 0.3.1
Date: Thu, 08 Mar 2018 14:51:17 +0000
Message-ID: <36528.patch.dccf64da3046@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/dccf64da304676f3b7086d5df475e4bf363661ea
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 pkgs/top-level/python-packages.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bde354a17ddd..9192033b075c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5116,6 +5116,32 @@ in {
 
   latexcodec = callPackage ../development/python-modules/latexcodec {};
 
+  knack = buildPythonPackage rec {
+    pname = "knack";
+    version = "0.3.1";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "0znlf9h14v7szadn04irwjr5zf5djgg4nmqxci4nl50yqmv1dszw";
+    };
+    propagatedBuildInputs = with self; [
+      enum34
+      tabulate_0_7_7
+      six
+      pyyaml
+      pygments
+      jmespath
+      colorama
+      argcomplete
+    ];
+    doCheck = false;
+    meta = {
+      description = "A Command-Line Interface framework";
+      homepage =  https://github.com/microsoft/knack;
+      license = licenses.mit;
+      maintainers = with maintainers; [ rubbish ];
+    };
+  };
+
   libsexy = callPackage ../development/python-modules/libsexy {
     libsexy = pkgs.libsexy;
   };
