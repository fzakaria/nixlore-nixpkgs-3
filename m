From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] Config::Onion:init at 1.007
Date: Tue, 02 Jul 2019 12:42:49 +0000
Message-ID: <64137.patch.0c8c246d3c14@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/0c8c246d3c14d6035bb4b8b4bf088d7854c0a6de
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ad4238fb23c0..c4d632b4a08a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2582,6 +2582,20 @@ let
     };
   };
 
+  ConfigOnion = buildPerlPackage rec {
+    name = "Config-Onion-1.007";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DS/DSHEROH/${name}.tar.gz";
+      sha256 = "327fddf68e138b2469e5a2bae37c733f87ca84caf61e1cfaa949be3d950da8af";
+    };
+    buildInputs = [ TestException YAML ];
+    propagatedBuildInputs = [ ConfigAny HashMergeSimple Moo ];
+    meta = {
+      description = "Layered configuration, because configs are like ogres";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   ConfigStd = buildPerlModule {
     name = "Config-Std-0.903";
     src = fetchurl {
