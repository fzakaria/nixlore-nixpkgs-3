From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] google_api_python_client: 1.2 -> 1.5.1
Date: Fri, 27 May 2016 13:08:11 +0000
Message-ID: <15753.patch.802d2babf5e8@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/802d2babf5e8d4692451e790931c344a64131f9c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35a9f3a26230..b5af8340ac65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10471,14 +10471,17 @@ in modules // {
 
 
   google_api_python_client = buildPythonPackage rec {
-    name = "google-api-python-client-1.2";
+    version = "1.5.1";
+    name = "google-api-python-client-${version}";
 
     src = pkgs.fetchurl {
-      url = "https://google-api-python-client.googlecode.com/files/google-api-python-client-1.2.tar.gz";
-      sha256 = "0xd619w71xk4ldmikxqhaaqn985rc2hy4ljgwfp50jb39afg7crw";
+      url = "https://github.com/google/google-api-python-client/archive/v${version}.tar.gz";
+      sha256 = "132v1rqlpzp396jr0xkaym0vw1i8kjnjy6yv9v0220jhvmwm1xaj";
     };
 
-    propagatedBuildInputs = with self; [ httplib2 ];
+    propagatedBuildInputs = with self; [ httplib2 uritemplate oauth2client simplejson ];
+
+    buildInputs = with self; [ unittest2 mock google ];
 
     meta = {
       description = "The core Python library for accessing Google APIs";
