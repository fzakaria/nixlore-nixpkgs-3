From: "Andreas Wagner" <andreas.wagner@lowfatcomputing.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Text-MultiMarkdown: init at 1.000035
Date: Sun, 30 Aug 2015 22:34:19 +0000
Message-ID: <9567.patch.91f11cd969a6@nixpkgs.nixlore.dev>
In-Reply-To: <9567@nixpkgs.nixlore.dev>
References: <9567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9567/commits/91f11cd969a6d291b780625a84bdc37116569ce1
X-GitHub-Login: lowfatcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0253bfa8d6e4..244ecc288e12 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11229,6 +11229,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TextMultiMarkdown = buildPerlPackage {
+    name = "Text-MultiMarkdown-1.000035";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/B/BO/BOBTFISH/Text-MultiMarkdown-1.000035.tar.gz;
+      sha256 = "2467dd13751dc2979d7c880b24e762952130fdf42a1ed3ee04fdf72d4b52646a";
+    };
+    buildInputs = [ ListMoreUtils TestException ];
+    propagatedBuildInputs = [ HTMLParser TextMarkdown ];
+    meta = {
+      description = "Convert MultiMarkdown syntax to (X)HTML";
+      license = "bsd";
+      maintainers = with maintainers; [ lowfatcomputing ];
+    };
+  };
+
   TextPDF = buildPerlPackage rec {
     name = "Text-PDF-0.29a";
     src = fetchurl {
