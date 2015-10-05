From: "makefu" <makefu@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.bepasty-server: init at 0.4.0
Date: Mon, 05 Oct 2015 14:29:00 +0000
Message-ID: <10239.patch.58d4ffc488f4@nixpkgs.nixlore.dev>
In-Reply-To: <10239@nixpkgs.nixlore.dev>
References: <10239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10239/commits/58d4ffc488f4151c3224da93844dc346b608c3c2
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3973669740c6..0299a22a11cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18587,6 +18587,33 @@ let
     };
   };
 
+  bepasty-server = buildPythonPackage rec {
+    name = "bepasty-server-${version}";
+    version = "0.4.0";
+    propagatedBuildInputs = with self;[
+      flask
+      pygments
+      xstatic
+      xstatic-bootbox
+      xstatic-bootstrap
+      xstatic-jquery
+      xstatic-jquery-file-upload
+      xstatic-jquery-ui
+      xstatic-pygments
+    ];
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/b/bepasty/bepasty-${version}.tar.gz";
+      sha256 = "0bs79pgrjlnkmjfyj2hllbx3rw757va5w2g2aghi9cydmsl7gyi4";
+    };
+
+    meta = {
+      homepage = http://github.com/bepasty/bepasty-server;
+      description = "binary pastebin server";
+      license = licenses.mit;
+      maintainers = [ maintainers.makefu ];
+    };
+  };
+
   xstatic = buildPythonPackage rec {
     name = "XStatic-${version}";
     version = "1.0.1";
