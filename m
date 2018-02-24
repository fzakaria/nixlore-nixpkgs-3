From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.TextBibTeX: also patch .bundle file
Date: Sat, 24 Feb 2018 02:35:33 +0000
Message-ID: <35438.patch.cafcd6e9f444@nixpkgs.nixlore.dev>
In-Reply-To: <35438@nixpkgs.nixlore.dev>
References: <35438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35438/commits/cafcd6e9f4442011da2dc35f6be5cbbd0868455d
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c1e29bb7f438..5b2b8f26eb9b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14581,6 +14581,7 @@ let self = _self // overrides; _self = with self; {
       install_name_tool -change "$oldPath" "$newPath" "$out/bin/biblex"
       install_name_tool -change "$oldPath" "$newPath" "$out/bin/bibparse"
       install_name_tool -change "$oldPath" "$newPath" "$out/bin/dumpnames"
+      install_name_tool -change "$oldPath" "$newPath" "$out/lib/perl5/site_perl/5.24.3/darwin-2level/auto/Text/BibTeX/BibTeX.bundle"
     '';
     meta = {
       description = "Interface to read and parse BibTeX files";
