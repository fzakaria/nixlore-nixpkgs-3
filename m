From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] awslogs: use fetchFromGitHub; add maintainer
Date: Mon, 05 Dec 2016 12:43:06 +0000
Message-ID: <20921.patch.1bf89f2037c8@nixpkgs.nixlore.dev>
In-Reply-To: <20921@nixpkgs.nixlore.dev>
References: <20921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20921/commits/1bf89f2037c8e1209ffac41612f75bf9116d3480
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f21f7a63d42..0bb8502802a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1545,9 +1545,11 @@ in {
   awslogs = buildPythonPackage rec {
     name = "awslogs-${version}";
     version = "0.7";
-    src = pkgs.fetchurl {
-      url = "https://github.com/jorgebastida/awslogs/archive/0.7.tar.gz";
-      sha256 = "0ywx6nb5p8x55fbmziqd79w1cnb3bidwrpyjfybbw755arl8yjv1";
+    src = pkgs.fetchFromGitHub {
+      owner = "jorgebastida";
+      repo = "awslogs";
+      rev = "${version}";
+      sha256 = "0dqf26h595l1fcnagxi8zsdarsxg3smsihxaqrvnki8fshhfdqsm";
     };
 
     doCheck = false;
@@ -1559,6 +1561,7 @@ in {
     meta = {
       homepage = https://github.com/jorgebastida/awslogs;
       description = "AWS CloudWatch logs for Humans";
+      maintainers = with maintainers; [ dbrock ];
       license = licenses.bsd3;
     };
   };
