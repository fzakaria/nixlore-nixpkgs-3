From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.DBDPg: disable tests
Date: Thu, 31 May 2018 09:48:07 +0000
Message-ID: <41305.patch.828ddc2e20e6@nixpkgs.nixlore.dev>
In-Reply-To: <41305@nixpkgs.nixlore.dev>
References: <41305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41305/commits/828ddc2e20e6644b054d9c7efc0d1c3f5c221a87
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was broken because tests freeze in sandbox, disable them.
Fixes #41199.
---
 pkgs/development/perl-modules/DBD-Pg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/perl-modules/DBD-Pg/default.nix b/pkgs/development/perl-modules/DBD-Pg/default.nix
index 3cf6880050b4..b9d287b2bf3c 100644
--- a/pkgs/development/perl-modules/DBD-Pg/default.nix
+++ b/pkgs/development/perl-modules/DBD-Pg/default.nix
@@ -13,6 +13,9 @@ buildPerlPackage rec {
 
   makeMakerFlags = "POSTGRES_HOME=${postgresql}";
 
+  # tests freeze in a sandbox
+  doCheck = false;
+
   meta = {
     homepage = http://search.cpan.org/dist/DBD-Pg/;
     description = "DBI PostgreSQL interface";
