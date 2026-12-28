From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/63] perl: vendor IO-Compress-2.225 and its dependencies
Date: Mon, 28 Dec 2026 03:13:29 +0000
Message-ID: <608321.patch.4dbc59f912da@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/4dbc59f912da4f9e7e1a3f0abc78054d3ee2cce4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031329.PK79vVM-nOqBzOSkUR13JywIfyxuGl8ub5hWLxqrciE@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 .../interpreters/perl/interpreter.nix         | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 3e05764b9fdc..3a3264baa036 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -148,6 +148,27 @@ let
         hash = "sha256-rbTolsADzSx8mhsIptlmD0TRKkBYwnRoFfIVMl2j7Lg=";
       };
     }
+    {
+      path = "cpan/Compress-Raw-Bzip2";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/P/PM/PMQS/Compress-Raw-Bzip2-2.225.tar.gz";
+        hash = "sha256-VUfdQQFBFjDjP6BOn0Pf2gb1XW88NCDWIH76rHvENjM=";
+      };
+    }
+    {
+      path = "cpan/Compress-Raw-Zlib";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/P/PM/PMQS/Compress-Raw-Zlib-2.226.tar.gz";
+        hash = "sha256-gNwQSnM5duukDb6Scs0y6/GDGVIE4L3TDiFKN9KsQss=";
+      };
+    }
+    {
+      path = "cpan/IO-Compress";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/P/PM/PMQS/IO-Compress-2.225.tar.gz";
+        hash = "sha256-UkQnm8WqKWN+THf0W15U2byMKeLwfSIYB4PMewbli18=";
+      };
+    }
   ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
