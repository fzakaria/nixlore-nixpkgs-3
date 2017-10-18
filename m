From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] perlPackages.StringRandom: init at 0.29
Date: Wed, 18 Oct 2017 15:05:52 +0000
Message-ID: <30542.patch.3455a1a54cbe@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542/commits/3455a1a54cbea27fbe5dc15df8168abb7a2df958
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1ceb1646c5a9..39341512c07a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12475,6 +12475,14 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  StringRandom = buildPerlModule rec {
+    name = "String-Random-0.29";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/${name}.tar.gz";
+      sha256 = "0p2sa5ah10hjf9jyqgfp9p4nkkwpnmaq60faxlzv47dbcrgad90x";
+    };
+  };
+
   StringRewritePrefix = buildPerlPackage {
     name = "String-RewritePrefix-0.007";
     src = fetchurl {
