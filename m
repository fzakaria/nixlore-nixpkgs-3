From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/63] perl: vendor podlators-v6.1.1
Date: Mon, 28 Dec 2026 03:12:42 +0000
Message-ID: <608321.patch.4d636644faef@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/4d636644faef8d8ea6c00c60a4e19b29a8083080
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index b450e7b5ba24..1c10b1b19338 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -106,6 +106,13 @@ let
         hash = "sha256-B6qNa4zurAmOgvZTdkbio5xM/OBRrkO0wOnKXVmKLUU=";
       };
     }
+    {
+      path = "cpan/podlators";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/R/RR/RRA/podlators-v6.1.1.tar.gz";
+        hash = "sha256-cJp9xKIlloPrL4nghexwz3Q3ENlQUQ5Insbdyj64DGg=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
