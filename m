From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/63] perl: vendor Archive-Tar-3.14
Date: Mon, 28 Dec 2026 03:13:25 +0000
Message-ID: <608321.patch.0624ac438bff@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/0624ac438bff5ca5fe7e2d9bcda8b86b1adf455a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031325.kZl5pXlQxMH7fBWGRsCcwXmM3kZ5QD090EC9eVPJ8zg@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 1b3682bb0ed7..b1c5869a0e6b 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -120,6 +120,13 @@ let
         hash = "sha256-yskTWtm5nRqy/B+oUOa7ImNGNSwlQMS+e8ClD5YgQhg=";
       };
     }
+    {
+      path = "cpan/Archive-Tar";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/B/BI/BINGOS/Archive-Tar-3.14.tar.gz";
+        hash = "sha256-F3zgUGEkr74++Vg2dh+weZyUG4e3m6xIm93Gzahg2QQ=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
