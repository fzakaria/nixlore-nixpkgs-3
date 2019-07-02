From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Log::Any::Adapter::Log4perl:init at 0.09
Date: Tue, 02 Jul 2019 12:42:50 +0000
Message-ID: <64137.patch.5ae8ba45c0b9@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/5ae8ba45c0b99c0a78d28dd2dbecf1c572e4af64
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c4d632b4a08a..f3009feed262 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8932,6 +8932,20 @@ let
     };
   };
 
+  LogAnyAdapterLog4perl = buildPerlPackage rec {
+    name = "Log-Any-Adapter-Log4perl-0.09";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/${name}.tar.gz";
+      sha256 = "1197d3e412214be208800cf7bf5057b1fea15424539a2a7927cfe46f716ec1a5";
+    };
+    propagatedBuildInputs = [ LogAny LogLog4perl ];
+    meta = {
+      homepage = https://github.com/preaction/Log-Any-Adapter-Log4perl;
+      description = "Log::Any adapter for Log::Log4perl";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   LogContextual = buildPerlPackage rec {
     name = "Log-Contextual-0.008001";
     src = fetchurl {
