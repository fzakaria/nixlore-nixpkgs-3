From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/63] perl: vendor libnet-3.19
Date: Mon, 28 Dec 2026 03:12:37 +0000
Message-ID: <608321.patch.dd292b55dad7@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/dd292b55dad7e19b67d6724492a0edfbccc5d051
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index a35db9f15110..3de8238b8214 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -92,6 +92,13 @@ let
         hash = "sha256-YEydEkND3reLzTEa8JedyN2okeBK6wHPzQaQPV72rrc=";
       };
     }
+    {
+      path = "cpan/libnet";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.19.tar.gz";
+        hash = "sha256-vhbqnlOygNzcxTkmDt8Dtj2vYpftKVzuYmXIBacUnOI=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
