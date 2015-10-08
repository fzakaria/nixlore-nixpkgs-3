From: "karsten gebbert" <k@ioctl.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace path to perl interpreter in recoll filter (closes #10286)
Date: Thu, 08 Oct 2015 11:04:31 +0000
Message-ID: <10287.patch.61f19c0d5941@nixpkgs.nixlore.dev>
In-Reply-To: <10287@nixpkgs.nixlore.dev>
References: <10287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10287/commits/61f19c0d5941b94817e639980f136001ee935bcb
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 3182f4a5c66c..07bceb05f00f 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl
-, qt4, xapian, file, python
+, qt4, xapian, file, python, perl
 , djvulibre, groff, libxslt, unzip, xpdf, antiword, catdoc, lyx
 , libwpd, unrtf, untex
 , ghostscript, gawk, gnugrep, gnused, gnutar, gzip, libiconv }:
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
       substituteInPlace  $f --replace unrtf         ${unrtf}/bin/unrtf
       substituteInPlace  $f --replace untex         ${untex}/bin/untex
       substituteInPlace  $f --replace wpd2html      ${libwpd}/bin/wpd2html
+      substituteInPlace  $f --replace /usr/bin/perl ${perl}/bin/perl
     done
   '';
 
