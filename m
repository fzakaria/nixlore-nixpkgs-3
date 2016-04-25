From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlalchemy: define sqlalchemy_1_0 attribute
Date: Mon, 25 Apr 2016 21:25:00 +0000
Message-ID: <14988.patch.f66e9fd10d75@nixpkgs.nixlore.dev>
In-Reply-To: <14988@nixpkgs.nixlore.dev>
References: <14988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14988/commits/f66e9fd10d7599651117ac32c8212afcf34b7bfa
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 447481db7b38..6bb1013bd72e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20940,7 +20940,9 @@ in modules // {
     };
   };
 
-  sqlalchemy = buildPythonPackage rec {
+  sqlalchemy = self.sqlalchemy_1_0;
+
+  sqlalchemy_1_0 = buildPythonPackage rec {
     name = "SQLAlchemy-${version}";
     version = "1.0.12";
 
