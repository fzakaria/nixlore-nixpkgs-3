From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] pythonPackages.sqlalchemy_migrate: a dummy change to trigger hydra build
Date: Fri, 05 Apr 2019 08:58:18 +0000
Message-ID: <58999.patch.4c089d328fe0@nixpkgs.nixlore.dev>
In-Reply-To: <58999@nixpkgs.nixlore.dev>
References: <58999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58999/commits/4c089d328fe0980617e1feb575d661ffc4350cc8
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package failed on release-18.09 after version bump backport. Can't
reproduce locally. This is to check if the test is flaky.
---
 pkgs/development/python-modules/sqlalchemy-migrate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix b/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
index 15966ae15bb8..49ac6414dd67 100644
--- a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
@@ -40,4 +40,6 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ makefu ];
   };
+
+  _hydra_please_try_again = 1;
 }
