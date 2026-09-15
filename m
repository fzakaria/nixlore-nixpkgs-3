From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] pdf-mcp: use fastmcp_3
Date: Tue, 15 Sep 2026 07:15:06 +0000
Message-ID: <563493.patch.60bdb1f933d9@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/60bdb1f933d9168fba0154fb99946be18309954b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071506.CK1y5qMcVskmZrn9M-c1xnuFAFVlyY6N4cYh8Spz0oI@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/pd/pdf-mcp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdf-mcp/package.nix b/pkgs/by-name/pd/pdf-mcp/package.nix
index ee41d97563d5..b7c660736128 100644
--- a/pkgs/by-name/pd/pdf-mcp/package.nix
+++ b/pkgs/by-name/pd/pdf-mcp/package.nix
@@ -9,7 +9,9 @@
 let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
-      # Necessary until fastmcp works with mcp 2.x
+      # Upstream requires MCP 1.x.
+      fastmcp = final.fastmcp_3;
+      fastmcp-slim = final.fastmcp-slim_3;
       mcp = final.mcp_1;
     }
   );
