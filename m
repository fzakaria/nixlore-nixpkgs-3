From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simp_le: init at 20151207
Date: Mon, 07 Dec 2015 15:58:55 +0000
Message-ID: <11528.patch.2e8da456133f@nixpkgs.nixlore.dev>
In-Reply-To: <11528@nixpkgs.nixlore.dev>
References: <11528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11528/commits/2e8da456133f0960c25909f2d3aa0ff597d70ddd
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c45c0c4061a..6f070f02a40e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16780,6 +16780,25 @@ in modules // {
     };
   };
 
+  simp_le = buildPythonPackage rec {
+    version = "20151207";
+    name = "simplegeneric-${version}";
+
+    src = pkgs.fetchgit {
+      url = "https://github.com/kuba/simp_le";
+      rev = "ac836bc0af988cb14dc0a83dc2039e7fa541b677";
+      sha256 = "6c471b57e1964f68ee99558fcd57196061dfe50cebd66856a239a5511f0d558f";
+    };
+
+    propagatedBuildInputs = with self; [ acme ];
+
+    meta = {
+      description = "Simple Let's Encrypt Client";
+      homepage = https://github.com/kuba/simp_le;
+      license = licenses.gpl3;
+    };
+  };
+
   simplegeneric = buildPythonPackage rec {
     version = "0.8.1";
     name = "simplegeneric-${version}";
