From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] pythonPackages.flask-migrage: disable tests
Date: Thu, 23 May 2019 22:12:37 +0000
Message-ID: <61977.patch.80394a111ac2@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/80394a111ac2581e7218f8ad776d74eb231b8bc6
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-migrate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
index 90c2349ae534..f1f3614d23b6 100644
--- a/pkgs/development/python-modules/flask-migrate/default.nix
+++ b/pkgs/development/python-modules/flask-migrate/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage rec {
     sha256 = "1awlb4q1l9iv794qjjxxyhcv4i69j77kh7nsg17a6kb909mglml3";
   };
 
+  doCheck = false;
+
   checkInputs = optional isPy3k glibcLocales;
   propagatedBuildInputs = [ flask flask_sqlalchemy flask_script alembic ];
 
