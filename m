From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libclang-py3: init at 0.3
Date: Tue, 19 Jan 2016 13:18:20 +0000
Message-ID: <12476.patch.9766414ca8fd@nixpkgs.nixlore.dev>
In-Reply-To: <12476@nixpkgs.nixlore.dev>
References: <12476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12476/commits/9766414ca8fd5900e50fb319cdd71ad7076ee2f1
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 474ea6a8a05f..28456a5ab398 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9922,6 +9922,20 @@ in modules // {
     };
   };
 
+  libclang-py3 = buildPythonPackage (rec {
+    name = "libclang-py3-0.3";
+
+    src = pkgs.fetchurl {
+      url = https://pypi.python.org/packages/source/l/libclang-py3/libclang-py3-0.3.tar.gz;
+      sha256 = "0sf6mdkn5riyfvzs9lfv23qa6s409xfw9irc71prdy3ddbkh783a";
+    };
+
+    meta = {
+      description = "Python3 bindings for libclang";
+      homepage = https://bitbucket.org/Anteru/python3-libclang;
+    };
+  });
+
 
   libcloud = buildPythonPackage (rec {
     name = "libcloud-0.18.0";
