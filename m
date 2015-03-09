From: "Richard Zetterberg" <richard.zetterberg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django: Adds pypyPackages.django_1_7
Date: Mon, 09 Mar 2015 12:58:54 +0000
Message-ID: <6729.patch.51ea9af95a87@nixpkgs.nixlore.dev>
In-Reply-To: <6729@nixpkgs.nixlore.dev>
References: <6729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6729/commits/51ea9af95a87fa6f27ad5eed6a0ca5c5b589183a
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5eba265d32a..7f8eefc8d38d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3901,6 +3901,24 @@ let
 
   django = self.django_1_6;
 
+  django_1_7 = buildPythonPackage rec {
+    name = "Django-${version}";
+    version = "1.7.5";
+
+    src = pkgs.fetchurl {
+      url = "http://www.djangoproject.com/m/releases/1.7/${name}.tar.gz";
+      sha256 = "1g302ird4kg7c1h8wjck8g8f8da2yaciain3v81zazf9969iyf8w";
+    };
+
+    # error: invalid command 'test'
+    doCheck = false;
+
+    meta = {
+      description = "A high-level Python Web framework";
+      homepage = https://www.djangoproject.com/;
+    };
+  };
+
   django_1_6 = buildPythonPackage rec {
     name = "Django-${version}";
     version = "1.6.6";
