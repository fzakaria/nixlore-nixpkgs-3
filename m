From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] Dispatch::Class:init at 0.02
Date: Tue, 02 Jul 2019 12:43:04 +0000
Message-ID: <64137.patch.71b33f98c8f9@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/71b33f98c8f9a3cce267f47b59d3780ef5738594
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2b0ccf91d145..28deb5e06309 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4608,6 +4608,19 @@ let
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
+  
+  DispatchClass = buildPerlPackage rec {
+    name = "Dispatch-Class-0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MAUKE/${name}.tar.gz";
+      sha256 = "d74db43b1af9e8bd46ffc15bfe4df1e5d810c42ce8582e937510dc2a2ca16582";
+    };
+    propagatedBuildInputs = [ ExporterTiny ];
+    meta = {
+      description = "Dispatch on the type (class) of an argument";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
 
   DistCheckConflicts = buildPerlPackage rec {
     name = "Dist-CheckConflicts-0.11";
