From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] almir: pin the sqlalchemy version used by zope.sqlalchemy to 8
Date: Sun, 30 Nov 2014 12:07:03 +0000
Message-ID: <5189.patch.8cc590710c0a@nixpkgs.nixlore.dev>
In-Reply-To: <5189@nixpkgs.nixlore.dev>
References: <5189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5189/commits/8cc590710c0ae0e24ce2f74dba8f1cf4a3d66e15
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, sqlalchemy 9 is used which triggers iElectric/almir#61
pinning it to 7 caused a build error. This does mean that both versions
are on the PYTHONPATH, but it seems to work.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcb7eb212a09..874a20958d8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -309,8 +309,8 @@ let
       self.transaction
       self.waitress
       self.webhelpers
-      self.zope_sqlalchemy
       self.psycopg2
+      (self.zope_sqlalchemy.override rec {propagatedBuildInputs = with self; [ sqlalchemy8 transaction ];})
     ];
 
     postInstall = ''
