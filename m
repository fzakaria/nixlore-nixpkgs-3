From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] [cpan2nix] perlPackages.ArrayFIFO: cleanup
Date: Tue, 30 Oct 2018 07:54:58 +0000
Message-ID: <49439.patch.67770649417b@nixpkgs.nixlore.dev>
In-Reply-To: <49439@nixpkgs.nixlore.dev>
References: <49439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49439/commits/67770649417b9c1732dbbbe96b08e188812ed468
X-GitHub-Login: vidurathegeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index aa756c9a0945..30d7a10d2e13 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -441,7 +441,7 @@ let self = _self // overrides; _self = with self; {
       url = "mirror://cpan/authors/id/D/DB/DBURKE/${name}.tar.gz";
       sha256 = "8082b7ca456d02c7c862ba409cbd62a9cafdb8c5832f5d7fb1d37ba8698ee5b1";
     };
-    buildInputs = [ TestSpec ];
+    buildInputs = [ TestDeep TestSpec TestTrap ];
     propagatedBuildInputs = [ Moose namespaceautoclean ];
     meta = {
       homepage = https://github.com/dwburke/perl-Array-FIFO;
