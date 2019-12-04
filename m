From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] command-not-found: suggest nix-shell as well
Date: Wed, 04 Dec 2019 17:28:39 +0000
Message-ID: <74993.patch.eb55292a97c2@nixpkgs.nixlore.dev>
In-Reply-To: <74993@nixpkgs.nixlore.dev>
References: <74993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74993/commits/eb55292a97c2b7cab8f4d9b87cbdaf044f633f19
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/command-not-found/command-not-found.pl | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index ab7aa204653c..df895fa64ed6 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -7,6 +7,7 @@ use String::ShellQuote;
 use Config;
 
 my $program = $ARGV[0];
+my $quoted_command = '"' . shell_quote(@ARGV) . '"';
 
 my $dbPath = "@dbPath@";
 
@@ -38,6 +39,9 @@ EOF
         print STDERR <<EOF;
 The program ‘$program’ is currently not installed. You can install it by typing:
   nix-env -iA nixos.$package
+
+Or run it once with:
+  nix-shell -p $package --run $quoted_command
 EOF
     }
 } else {
@@ -46,6 +50,8 @@ The program ‘$program’ is currently not installed. It is provided by
 several packages. You can install it by typing one of the following:
 EOF
     print STDERR "  nix-env -iA nixos.$_->{package}\n" foreach @$res;
+    print STDERR "\nOr run it once with:\n";
+    print STDERR "  nix-shell -p $_->{package} --run $quoted_command\n" foreach @$res;
 }
 
 exit 127;
