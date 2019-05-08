From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] perlPackages.DangaSocket: init at 1.61
Date: Wed, 08 May 2019 19:50:10 +0000
Message-ID: <61158.patch.136f1c35649e@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158/commits/136f1c35649ed5c0ea8680db9e217904bb40bb65
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f1770cfa9d45..dd9c01eb6fcb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3480,6 +3480,20 @@ let
     buildInputs = [ TestRequires ];
   };
 
+  DangaSocket = buildPerlPackage rec {
+    pname = "Danga-Socket";
+    version = "1.61";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/B/BR/BRADFITZ/${pname}-${version}.tar.gz";
+      sha256 = "0nciapvxnc922ms304af0vavz1kgyr45ard8wc659k9srqar4hwf";
+    };
+    propagatedBuildInputs = [ SysSyscall ];
+    meta = {
+      description = "Event loop and event-driven async socket base class";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   DataClone = buildPerlPackage {
     pname = "Data-Clone";
     version = "0.004";
