From: "Ruud van Asseldonk" <ruud@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sqlalchemy: Add Postgres support
Date: Thu, 04 Jul 2019 08:09:26 +0000
Message-ID: <64284.patch.6e1c75a25143@nixpkgs.nixlore.dev>
In-Reply-To: <64284@nixpkgs.nixlore.dev>
References: <64284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64284/commits/6e1c75a251430e0b3673628e932c2037e4dbe82d
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a propagated dependency on Psycopg2, which is needed for
Postgres support in SQLAlchemy. The dependency can be turned off with
a flag.

Psycopg2 in SQLAlchemy is in turn needed to use Alembic with Postgres.
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index c7ff2e56f02b..2b36b4ffa878 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -6,6 +6,8 @@
 , mock
 , isPy3k
 , pysqlite
+, withPsycopg2 ? true
+, psycopg2
 }:
 
 buildPythonPackage rec {
@@ -27,6 +29,8 @@ buildPythonPackage rec {
     })
   ];
 
+  propagatedBuildInputs = lib.optional withPsycopg2 psycopg2;
+
   checkInputs = [
     pytest
     mock
