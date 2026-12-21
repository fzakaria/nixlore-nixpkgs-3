From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kicad-mcp-pro: init
Date: Mon, 21 Dec 2026 22:05:21 +0000
Message-ID: <605735.patch.25414effeb7f@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/25414effeb7fc1db4987cf0488eca597fb794bfb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220521.R5AoxcX3ZO7fQq_P8-DtICQtP6YrTKGqeUX2ukDTrtA@z>

The MCP server is a command, used by agents through stdio, so expose it
outside the Python set as well.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/by-name/ki/kicad-mcp-pro/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/ki/kicad-mcp-pro/package.nix

diff --git a/pkgs/by-name/ki/kicad-mcp-pro/package.nix b/pkgs/by-name/ki/kicad-mcp-pro/package.nix
new file mode 100644
index 000000000000..82fd1dfbcab3
--- /dev/null
+++ b/pkgs/by-name/ki/kicad-mcp-pro/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.kicad-mcp-pro
