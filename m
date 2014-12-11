From: =?utf-8?q?Alexis_M=C3=A9taireau?= <alexis@notmyidea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] Add pymysql v 0.6.3
Date: Thu, 11 Dec 2014 23:06:48 +0000
Message-ID: <5301.patch.d6247c98c311@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301/commits/d6247c98c311ad5057647510eb2209b247b2003e
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d87012bf068..98918d4be38e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5637,6 +5637,15 @@ let
     };
   });
 
+  pymysql = buildPythonPackage rec {
+    name = "pymysql-${version}";
+    version = "0.6.3";
+    src = pkgs.fetchgit {
+      url = https://github.com/PyMySQL/PyMySQL.git;
+      rev = "refs/tags/pymysql-${version}";
+      sha256 = "1m9fr2x49s3aixlmccr3w80skl19dya9h3x69wgl6ly1z27iyg24";
+    };
+  };
 
   MySQL_python = buildPythonPackage {
     name = "MySQL-python-1.2.3";
