From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/63] perl: vendor Module-Load-0.40
Date: Mon, 28 Dec 2026 03:12:38 +0000
Message-ID: <608321.patch.bfa64bf6e32b@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/bfa64bf6e32b9aaf8c6ccec42fd369de9de443df
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 3de8238b8214..b450e7b5ba24 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -99,6 +99,13 @@ let
         hash = "sha256-vhbqnlOygNzcxTkmDt8Dtj2vYpftKVzuYmXIBacUnOI=";
       };
     }
+    {
+      path = "cpan/Module-Load";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/B/BI/BINGOS/Module-Load-0.40.tar.gz";
+        hash = "sha256-B6qNa4zurAmOgvZTdkbio5xM/OBRrkO0wOnKXVmKLUU=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
