From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki-mcp-server: init at 0.22.0
Date: Sun, 18 Oct 2026 16:08:32 +0000
Message-ID: <575651.patch.9c92ce5e8011@nixpkgs.nixlore.dev>
In-Reply-To: <575651@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651/commits/9c92ce5e8011fc0e1077d38c4032598d54350384
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/mediawiki-mcp-server/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/me/mediawiki-mcp-server/package.nix

diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
new file mode 100644
index 000000000000..4ddeaab22f16
--- /dev/null
+++ b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mediawiki-mcp-server";
+  version = "0.22.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ProfessionalWiki";
+    repo = "MediaWiki-MCP-Server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0WV3J7yA33ajH5BtvX7uEndRUEnooJQU2oGiWYtKcbQ=";
+  };
+
+  nativeBuildInputs = [
+    jq
+  ];
+
+  # Disable the prepare script that runs after `npm install`,
+  # because it tries to access paths outside the sandbox and we do not need it
+  preBuild = ''
+    jq 'del(.scripts.prepare)' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+
+  npmDepsHash = "sha256-+E2EUVlm3KmERFQnRb7XAvy6KgplmKcWqRUCeGuOG+o=";
+
+  npmBuildScript = "build";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Model Context Protocol server for MediaWiki";
+    homepage = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server";
+    changelog = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "mediawiki-mcp-server";
+  };
+})
