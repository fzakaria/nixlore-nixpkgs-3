From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] perlPackages.DevelLeak: init at 0.03
Date: Wed, 08 May 2019 19:50:11 +0000
Message-ID: <61158.patch.14e2ca1a5a22@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158/commits/14e2ca1a5a22e11be5aeb78f69ceff3fb9fb4777
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dd9c01eb6fcb..6cd8a3f29de9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4753,6 +4753,15 @@ let
     };
   };
 
+  DevelLeak = buildPerlPackage rec {
+    pname = "Devel-Leak";
+    version = "0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/N/NI/NI-S/${pname}-${version}.tar.gz";
+      sha256 = "0lkj2xwc3lhxv7scl43r8kfmls4am0b98sqf5vmf7d72257w6hkg";
+    };
+  };
+
   DevelNYTProf = buildPerlPackage {
     pname = "Devel-NYTProf";
     version = "6.06";
