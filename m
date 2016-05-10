From: "Jon Chase" <code.cyrbon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: add pylongecity
Date: Tue, 10 May 2016 14:55:16 +0000
Message-ID: <15358.patch.3f1dcbd42697@nixpkgs.nixlore.dev>
In-Reply-To: <15358@nixpkgs.nixlore.dev>
References: <15358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15358/commits/3f1dcbd42697b1e015f7f88580fc5db6110cafb0
X-GitHub-Login: cyrbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3ff56d5c9f7..08c00c465f1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25982,6 +25982,26 @@ in modules // {
     };
   };
 
+  pylongecity = buildPythonPackage rec {
+    pname = "pylongecity";
+    name = pname + "-" + version;
+    version = "0.1.1";
+    disabled = !(isPy35);
+    src = pkgs.fetchFromGitHub {
+      owner = "cyrbon";
+      repo = pname;
+      rev = version;
+      sha256 = "1dgg810x9vyfdn932h0im866m4az70hqjk5xpn3v1qn9l798bbxq";
+    };
+    doCheck = false;
+    propagatedBuildInputs = with self; [requests2 pyquery joblib]; 
+    meta = {
+      homepage = "http://github.com/cyrbon/pylongecity/";
+      description = "Simple script to search longecity threads for relevant information";
+      license = licenses.asl20; 
+    };
+  };
+
   jenkins-job-builder = buildPythonPackage rec {
     name = "jenkins-job-builder-1.4.0";
     disabled = ! (isPy26 || isPy27);
