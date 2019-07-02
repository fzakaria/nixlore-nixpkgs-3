From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] Test::LWP::UserAgent:init at 0.033
Date: Tue, 02 Jul 2019 12:42:51 +0000
Message-ID: <64137.patch.80d2b04ef937@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/80d2b04ef937f0c83c15629121c9a534a6d005f8
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f3009feed262..5d6d5f145833 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15639,6 +15639,21 @@ let
     };
   };
 
+  TestLWPUserAgent = buildPerlPackage rec {
+    name = "Test-LWP-UserAgent-0.033";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/ET/ETHER/${name}.tar.gz";
+      sha256 = "4bb7c74377d80f71e681c0aaf4c8d6cb511a22e3538c12f625595e578c94d20d";
+    };
+    buildInputs = [ PathTiny TestDeep TestFatal TestNeeds TestRequiresInternet TestWarnings self."if" ];
+    propagatedBuildInputs = [ HTTPDate HTTPMessage LWP SafeIsa TryTiny URI namespaceclean ];
+    meta = {
+      homepage = https://github.com/karenetheridge/Test-LWP-UserAgent;
+      description = "A LWP::UserAgent suitable for simulating and testing network calls";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   TestMemoryCycle = buildPerlPackage rec {
     name = "Test-Memory-Cycle-1.06";
     src = fetchurl {
