From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki-mcp-server: init at 0.25.0
Date: Sun, 18 Oct 2026 16:08:32 +0000
Message-ID: <575651.patch.5410712f1daf@nixpkgs.nixlore.dev>
In-Reply-To: <575651@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651/commits/5410712f1daf22021f3ce2ac548910367f39885d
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
index 000000000000..f5b3336a6dd2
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
+  version = "0.25.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ProfessionalWiki";
+    repo = "MediaWiki-MCP-Server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9R+OqTE9nyPVigMZwTvOXVj+TBvsZe0bQk7dJu1Ri5M=";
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
+  npmDepsHash = "sha256-z9oFEIBZ/El7eHJBnVGNIqP6R/SjY3WZnU/b6/ELlWI=";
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
