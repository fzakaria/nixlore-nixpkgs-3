From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] command-not-found.pl: don't rely on Config.pm anymore
Date: Sat, 13 Aug 2016 15:48:07 +0000
Message-ID: <17715.patch.5638a431d441@nixpkgs.nixlore.dev>
In-Reply-To: <17715@nixpkgs.nixlore.dev>
References: <17715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17715/commits/5638a431d441fdbb9b66c333e7f381bc30920bd1
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/command-not-found/command-not-found.pl | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 5bdda26592e6..0806689d7b1a 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -4,7 +4,6 @@ use strict;
 use DBI;
 use DBD::SQLite;
 use String::ShellQuote;
-use Config;
 
 my $program = $ARGV[0];
 
@@ -15,7 +14,7 @@ my $dbh = DBI->connect("dbi:SQLite:dbname=$dbPath", "", "")
 $dbh->{RaiseError} = 0;
 $dbh->{PrintError} = 0;
 
-my $system = $ENV{"NIX_SYSTEM"} // $Config{myarchname};
+my $system = $ENV{"NIX_SYSTEM"} // substr `nix-instantiate --eval -E builtins.currentSystem`, 1, -2;
 
 my $res = $dbh->selectall_arrayref(
     "select package from Programs where system = ? and name = ?",
