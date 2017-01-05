From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable tests for zope.configuration on Python3.6
Date: Thu, 05 Jan 2017 09:33:05 +0000
Message-ID: <21672.patch.f67a059a9d02@nixpkgs.nixlore.dev>
In-Reply-To: <21672@nixpkgs.nixlore.dev>
References: <21672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21672/commits/f67a059a9d02d8b37863072e2cfd241526413fcc
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f0b5e10896c..740a94ea54c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27230,6 +27230,8 @@ EOF
       sha256 = "1x9dfqypgympnlm25p9m43xh4qv3p7d75vksv9pzqibrb4cggw5n";
     };
 
+    doCheck = pythonOlder "3.6";
+
     propagatedBuildInputs = with self; [ zope_i18nmessageid zope_schema ];
 
     meta = {
