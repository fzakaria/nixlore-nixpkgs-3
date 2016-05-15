From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-maatkit: fix build
Date: Sun, 15 May 2016 21:38:52 +0000
Message-ID: <15485.patch.912b94b5321d@nixpkgs.nixlore.dev>
In-Reply-To: <15485@nixpkgs.nixlore.dev>
References: <15485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15485/commits/912b94b5321dedc2bbf0d9509eb0ad88429852f8
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/maatkit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/perl-modules/maatkit/default.nix b/pkgs/development/perl-modules/maatkit/default.nix
index 2b412d518c5c..e301bd1009fb 100644
--- a/pkgs/development/perl-modules/maatkit/default.nix
+++ b/pkgs/development/perl-modules/maatkit/default.nix
@@ -8,6 +8,8 @@ buildPerlPackage rec {
     sha256 = "1a7rxrddkrsfxb2wj01ha91ld0vapfkqcy8j9p08l76zz2l8p2v1";
   };
 
+  outputs = [ "out" ];
+
   buildInputs = [ DBDmysql ] ;
 
   preConfigure = ''
