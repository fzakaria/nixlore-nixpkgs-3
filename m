From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] perlPackages.LocaleGettext: disable tests on darwin
Date: Mon, 13 Apr 2020 13:40:45 +0000
Message-ID: <85151.patch.d2038365c974@nixpkgs.nixlore.dev>
In-Reply-To: <85151@nixpkgs.nixlore.dev>
References: <85151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85151/commits/d2038365c974cf7fb6f346543a7240d2bcb88ca7
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index aa50da11edfe..b3ff181b1bd0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10669,6 +10669,7 @@ let
     pname = "gettext";
     version = "1.07";
     buildInputs = [ pkgs.gettext ];
+    doCheck = !stdenv.isDarwin;
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PV/PVANDRY/gettext-1.07.tar.gz";
       sha256 = "05cwqjxxary11di03gg3fm6j9lbvg1dr2wpr311c1rwp8salg7ch";
