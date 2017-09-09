From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-ApacheTest: mark broken
Date: Sat, 09 Sep 2017 16:37:19 +0000
Message-ID: <29155.patch.39a7a571fd81@nixpkgs.nixlore.dev>
In-Reply-To: <29155@nixpkgs.nixlore.dev>
References: <29155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29155/commits/39a7a571fd8172411d65a8a13e7ad7c919a4c139
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b6ee864e1155..fd10a86d5905 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -229,6 +229,10 @@ let self = _self // overrides; _self = with self; {
       url = mirror://cpan/authors/id/P/PH/PHRED/Apache-Test-1.38.tar.gz;
       sha256 = "321717f58636ed0aa85cba6d69fc01e2ccbc90ba71ec2dcc2134d8401af65145";
     };
+    meta = {
+      # tests fail
+      broken = true;
+
   };
 
   AppCLI = buildPerlPackage {
