From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] beancount-import: init at adf0070a303c96a7bf1385cce01c93d8a042fcf9
Date: Mon, 29 Aug 2016 12:15:40 +0000
Message-ID: <18084.patch.b640d825abe2@nixpkgs.nixlore.dev>
In-Reply-To: <18084@nixpkgs.nixlore.dev>
References: <18084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18084/commits/b640d825abe21cd473530feaa7972ee8654aae88
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7948002f44f9..9859da9b4d8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1803,6 +1803,31 @@ in modules // {
     };
   };
 
+  beancount-import = buildPythonPackage (rec {
+    name = "beancount-import-adf0070a303c96a7bf1385cce01c93d8a042fcf9";
+
+    src = pkgs.fetchgit {
+      url = "https://github.com/jbms/beancount-import";
+      rev = "adf0070a303c96a7bf1385cce01c93d8a042fcf9";
+      sha256 = "1yilsbaxxmsvrpjjykk90ncg9c9k8qziffr6dbdrsjr1bfcj0mhf";
+    };
+
+    buildInputs = with self; [
+      nltk
+      numpy
+      scikitlearn
+      npyscreen
+
+      pkgs.beancount
+
+    ];
+
+    meta = {
+      homepage = https://github.com/jbms/beancount-import;
+      license = "gpl2";
+    };
+  });
+
   beautifulsoup = buildPythonPackage (rec {
     name = "beautifulsoup-3.2.1";
     disabled = isPy3k;
