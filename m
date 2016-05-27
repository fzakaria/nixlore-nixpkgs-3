From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pythonPackages.google: init at 1.9.1
Date: Fri, 27 May 2016 13:08:09 +0000
Message-ID: <15753.patch.63da4ce93844@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/63da4ce938442660b7230ebc52c1c6db732c594c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2406df879b8f..32054140c9ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10450,6 +10450,26 @@ in modules // {
     propagatedBuildInputs = with self; [ oauth2client gdata simplejson httplib2 keyring six rsa ];
   };
 
+  google = buildPythonPackage rec {
+    version = "1.9.1";
+    name = "google-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/g/google/${name}.tar.gz";
+      sha256 = "0vyz8n8jpgq9hk9nrini0vsikqmi6h3xlvhfi7h6x2hjsf0kkp5d";
+    };
+
+    buildInputs = with self; [ beautifulsoup4 ];
+
+    meta = {
+      description = "Python bindings to the Google search engine";
+      homepage = "http://breakingcode.wordpress.com/";
+      license = licenses.bsd;
+      platforms = platforms.unix;
+    };
+  };
+
+
   google_api_python_client = buildPythonPackage rec {
     name = "google-api-python-client-1.2";
 
