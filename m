From: "Zohar Babin" <zohar.babin@kaltura.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] web-researcher-mcp: init at 1.53.1
Date: Thu, 20 Aug 2026 17:31:22 +0000
Message-ID: <554755.patch.2cabab04c19b@nixpkgs.nixlore.dev>
In-Reply-To: <554755@nixpkgs.nixlore.dev>
References: <554755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554755/commits/2cabab04c19b06d1b3e1a3cea0d6a97c9704d978
X-GitHub-Login: zoharbabin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 .../by-name/we/web-researcher-mcp/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/we/web-researcher-mcp/package.nix

diff --git a/pkgs/by-name/we/web-researcher-mcp/package.nix b/pkgs/by-name/we/web-researcher-mcp/package.nix
new file mode 100644
index 000000000000..b5f852f5eadb
--- /dev/null
+++ b/pkgs/by-name/we/web-researcher-mcp/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  go_1_27,
+}:
+
+# go.mod requires go >= 1.27.5; nixpkgs' default `go` hasn't caught up yet.
+# Drop this override once nixpkgs' default go is >= 1.27.5.
+(buildGoModule.override { go = go_1_27; }) (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "web-researcher-mcp";
+  version = "1.53.1";
+
+  src = fetchFromGitHub {
+    owner = "zoharbabin";
+    repo = "web-researcher-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2x7hemAm6Aor+dBhUa0kgFXjTEwgHo2InwRFZZ3MTJQ=";
+  };
+
+  # Pure Go, no C dependencies.
+  env.CGO_ENABLED = 0;
+
+  vendorHash = "sha256-1EhlZgm4RjO6/8tvV1h/zCux7ewukJ9tG33v7P+pbQ4=";
+
+  # A developer tool that only generates the Python client.
+  excludedPackages = [ "cmd/gen-python-client" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # The sandbox has no network and no browser. -short skips the tests that
+  # download files. -skip leaves out the browser tests and one DNS test.
+  checkFlags = [
+    "-short"
+    "-skip"
+    "TestBrowserScrape|TestHeadless|TestRod|TestBrowserNoSandbox|TestLinkVerifier_FailureCauses"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MCP server that gives AI assistants web search, content extraction, and multi-source research with verifiable citations";
+    longDescription = ''
+      web-researcher-mcp is a Model Context Protocol (MCP) server that gives AI
+      assistants web search, content extraction, academic/patent/SEC filing/
+      case-law/economic data lookup, and multi-step research with real, verifiable
+      citations. Supports DuckDuckGo (zero-config), Brave,
+      Exa, Tavily, and more. Runs over STDIO or HTTP transport.
+    '';
+    homepage = "https://github.com/zoharbabin/web-researcher-mcp";
+    changelog = "https://github.com/zoharbabin/web-researcher-mcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zoharbabin ];
+    mainProgram = "web-researcher-mcp";
+    platforms = lib.platforms.unix;
+  };
+})
