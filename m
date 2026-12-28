From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/63] perl: vendor Text-Balanced-2.08
Date: Mon, 28 Dec 2026 03:13:28 +0000
Message-ID: <608321.patch.70d51716a1ac@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/70d51716a1ac6477838411512919398e191a30ad
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031328.chW2htb9ii-nWt3rTgjzUbsXHXKZ5FCO9khEaFedkB8@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 1ae653de2a54..3e05764b9fdc 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -141,6 +141,13 @@ let
         hash = "sha256-1TQAaMP2Q5N5j7t3y3khRbjdvv2m/Tibtcx2Qr8hPv8=";
       };
     }
+    {
+      path = "cpan/Text-Balanced";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/S/SH/SHAY/Text-Balanced-2.08.tar.gz";
+        hash = "sha256-rbTolsADzSx8mhsIptlmD0TRKkBYwnRoFfIVMl2j7Lg=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
