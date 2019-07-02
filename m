From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] Any::URI::Escape:init at 0.01
Date: Tue, 02 Jul 2019 12:42:52 +0000
Message-ID: <64137.patch.02b5ced0c648@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/02b5ced0c6489b0649d4a1c83549b722a7682a43
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5d6d5f145833..2557de534d2f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -271,6 +271,19 @@ let
     };
     propagatedBuildInputs = [ Moose Mouse ];
   };
+  
+  AnyURIEscape = buildPerlPackage rec {
+    name = "Any-URI-Escape-0.01";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PH/PHRED/${name}.tar.gz";
+      sha256 = "e3813cec9f108fa5c0be66e08c1986bfba4d242151b0f9f4ec5e0c5e17108c4c";
+    };
+    propagatedBuildInputs = [ URI ];
+    meta = {
+      description = "Load URI::Escape::XS preferentially over URI::Escape";
+      license = stdenv.lib.licenses.unknown;
+    };
+  };
 
   ApacheAuthCookie = buildPerlPackage rec {
     name = "Apache-AuthCookie-3.27";
