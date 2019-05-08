From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] perlPackages.SysSyscall: init at 0.25
Date: Wed, 08 May 2019 19:50:09 +0000
Message-ID: <61158.patch.3206359b9a5d@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158/commits/3206359b9a5d8fb1fe02933f0d7d5590a436ca83
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 338e4b61ff48..f1770cfa9d45 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15778,6 +15778,19 @@ let
     };
   };
 
+  SysSyscall = buildPerlPackage rec {
+    pname = "Sys-Syscall";
+    version = "0.25";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/B/BR/BRADFITZ/${pname}-${version}.tar.gz";
+      sha256 = "1r8k4q04dhs191zgdfgiagvbra770hx0bm6x24jsykxn0c6ghi8y";
+    };
+    meta = {
+      description = "access system calls that Perl doesn't normally provide access to";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   SysSyslog = buildPerlPackage {
     pname = "Sys-Syslog";
     version = "0.35";
