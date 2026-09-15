From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] hindsight-api-slim: use fastmcp_3
Date: Tue, 15 Sep 2026 07:15:07 +0000
Message-ID: <563493.patch.4aae27197d16@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/4aae27197d16055663fd1e185e4fcacaa1639a7b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071507.0ge_RfW0769wotw_PwMEBYwTBuM_Z2yshU7V6AWh6Io@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 678ce421d4a2..2cd4361cfe28 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -8,7 +8,9 @@
 let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
-      # Necessary until fastmcp works with mcp 2.x
+      # This version requires the FastMCP 3 / MCP 1 stack.
+      fastmcp = final.fastmcp_3;
+      fastmcp-slim = final.fastmcp-slim_3;
       mcp = final.mcp_1;
     }
   );
