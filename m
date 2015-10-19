From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-TextCSVEncoded: init at 0.24
Date: Mon, 19 Oct 2015 17:56:02 +0000
Message-ID: <10482.patch.aedd0386ccee@nixpkgs.nixlore.dev>
In-Reply-To: <10482@nixpkgs.nixlore.dev>
References: <10482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10482/commits/aedd0386ccee2c4079997321a5a2d5e4b330e827
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c38652235542..4bf1efef2444 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11427,6 +11427,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TextCSVEncoded = buildPerlPackage rec {
+    name = "Text-CSV-Encoded-0.24";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/Z/ZA/ZARQUON/${name}.tar.gz";
+      sha256 = "ce8f307dabdcb623cfc385c175152b0f465096d449b9c828efbe6611efcab0d5";
+    };
+    propagatedBuildInputs = [ TextCSV ];
+    meta = {
+      description = "Encoding aware Text::CSV";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = [ maintainers.rycee ];
+    };
+  };
+
   TextCSV_XS = buildPerlPackage {
     name = "Text-CSV_XS-1.19.tgz";
     src = fetchurl {
