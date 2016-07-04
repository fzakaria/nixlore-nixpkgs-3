From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Lingua-Translit: init at 1.26
Date: Mon, 04 Jul 2016 09:22:55 +0000
Message-ID: <16692.patch.fffc65172ac5@nixpkgs.nixlore.dev>
In-Reply-To: <16692@nixpkgs.nixlore.dev>
References: <16692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16692/commits/fffc65172ac55cd9f36796ffd2a27726cc7619e7
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fddae3205fc3..def397a3e180 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13795,6 +13795,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  LinguaTranslit = buildPerlPackage {
+    name = "Lingua-Translit-1.26";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/A/AL/ALINKE/Lingua-Translit-0.26.tar.gz;
+      sha256 = "161589h08kzliga17i2g0hb0yn4cjmb8rdiyadq5bw97974bac14";
+    };
+    meta = {
+      maintainers = [ maintainers.vrthra ];
+      description = "Transliterates text between writing systems";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   UnicodeNormalize = buildPerlPackage {
     name = "Unicode-Normalize-1.19";
     src = fetchurl {
