From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.livereload: init at 2.4.1
Date: Sat, 28 May 2016 16:36:30 +0000
Message-ID: <15785.patch.c36b6e4eb089@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/c36b6e4eb08944a093032bf8a9ce427e92744636
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edd7bb62207b..8281e0a5b799 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15662,6 +15662,25 @@ in modules // {
     };
   };
 
+  livereload = buildPythonPackage rec {
+    version = "2.4.1";
+    name = "livereload-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/lepture/python-livereload/archive/v${version}.tar.gz";
+      sha256 = "0m8b4f6wkrsh45ldqrq2l9ynv2dzlgb34bkwc7hzi0cihsfgwaca";
+    };
+
+    buildInputs = with self; [ tornado six ];
+
+    meta = {
+      homepage = https://github.com/lepture/python-livereload;
+      description = ''livereload server in python'';
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ matthiasbeyer ];
+    };
+  };
+
   livestreamer = buildPythonPackage rec {
     version = "1.12.2";
     name = "livestreamer-${version}";
