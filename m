From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devtools-mcp: 0.10.7 -> 0.11.2, rename to firefox-mcp
Date: Sat, 26 Dec 2026 20:45:50 +0000
Message-ID: <607764.patch.504bdc1ec4f0@nixpkgs.nixlore.dev>
In-Reply-To: <607764@nixpkgs.nixlore.dev>
References: <607764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607764/commits/504bdc1ec4f03d4e56ec2aa5612bc121cd73803f
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md          |  3 +
 .../fi/firefox-devtools-mcp/package.nix       | 61 ------------------
 pkgs/by-name/fi/firefox-mcp/package.nix       | 62 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 66 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firefox-devtools-mcp/package.nix
 create mode 100644 pkgs/by-name/fi/firefox-mcp/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index a656aef9c5bc..2103ef83023a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -25,6 +25,9 @@
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
+- `firefox-devtools-mcp` has been renamed to `firefox-mcp` and now requires Firefox 153 or later.
+  The old package attribute and executable name remain available for compatibility.
+
 - `comodoro` 3.0.0 brings breaking changes.
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
diff --git a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
deleted file mode 100644
index 3c8c163e9c76..000000000000
--- a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  makeWrapper,
-  geckodriver,
-  nix-update-script,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "firefox-devtools-mcp";
-  version = "0.10.7";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "mozilla";
-    repo = "firefox-devtools-mcp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-B/BL2ou9l5wgAzvc0PiuMphYp/mRmw3c4bRsynugAKs=";
-  };
-
-  npmDepsHash = "sha256-tSufdG4ov8GCrB7bZmLpw78fJlc5qo7EKy4FikVy938=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  # The `geckodriver` npm dependency's install script downloads a prebuilt binary from the network,
-  # which is unavailable in the sandbox. The server locates geckodriver on PATH first (see
-  # src/firefox/core.ts), so skip the install scripts and provide geckodriver from nixpkgs via the
-  # wrapper below.
-  npmFlags = [ "--ignore-scripts" ];
-
-  # `npm run build` (tsup) emits dist/index.js, the package's bin entry point.
-  postInstall = ''
-    wrapProgram $out/bin/firefox-devtools-mcp \
-      --prefix PATH : ${lib.makeBinPath [ geckodriver ]}
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Model Context Protocol server for Firefox DevTools automation";
-    longDescription = ''
-      A Model Context Protocol (MCP) server that automates Firefox via WebDriver BiDi.
-      It works with MCP clients such as Claude Code, Claude Desktop, Cursor and Cline,
-      exposing tools to navigate pages, take snapshots, inspect the DOM, capture network requests
-      and console messages, take screenshots and more.
-
-      A local Firefox installation is required at runtime.
-    '';
-    homepage = "https://github.com/mozilla/firefox-devtools-mcp";
-    changelog = "https://github.com/mozilla/firefox-devtools-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ philiptaron ];
-    mainProgram = "firefox-devtools-mcp";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/fi/firefox-mcp/package.nix b/pkgs/by-name/fi/firefox-mcp/package.nix
new file mode 100644
index 000000000000..2c276fbec9e3
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-mcp/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  geckodriver,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "firefox-mcp";
+  version = "0.11.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "firefox-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-47ZWiY9mB+KhP2gpR94yHrey/zm0boXwbN+wuxHtdds=";
+  };
+
+  npmDepsHash = "sha256-eEsatjsovS77l00qdDsW/SmL0+MDEBE5dA0PoqsHTvE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The `geckodriver` npm dependency's install script downloads a prebuilt binary from the network,
+  # which is unavailable in the sandbox. The server locates geckodriver on PATH first (see
+  # src/firefox/core.ts), so skip the install scripts and provide geckodriver from nixpkgs via the
+  # wrapper below.
+  npmFlags = [ "--ignore-scripts" ];
+
+  # `npm run build` (tsup) emits dist/index.js, the package's bin entry point.
+  postInstall = ''
+    wrapProgram $out/bin/firefox-mcp \
+      --prefix PATH : ${lib.makeBinPath [ geckodriver ]}
+    ln -s firefox-mcp $out/bin/firefox-devtools-mcp
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Model Context Protocol server for Firefox DevTools automation";
+    longDescription = ''
+      A Model Context Protocol (MCP) server that automates Firefox via WebDriver BiDi.
+      It works with MCP clients such as Claude Code, Claude Desktop, Cursor and Cline,
+      exposing tools to navigate pages, take snapshots, inspect the DOM, capture network requests
+      and console messages, take screenshots and more.
+
+      Firefox 153 or later is required at runtime.
+    '';
+    homepage = "https://github.com/mozilla/firefox-mcp";
+    changelog = "https://github.com/mozilla/firefox-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ philiptaron ];
+    mainProgram = "firefox-mcp";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b5b3c330cc3f..45a06ed1c7eb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -952,6 +952,7 @@ mapAliases {
   firefox-beta-bin = warnAlias "`firefox-beta-bin` is removed.  Please use `firefox-beta` or `firefox-bin` instead." firefox-beta; # Added 2025-06-06
   firefox-beta-unwrapped = warnAlias "'firefox-beta-unwrapped' has been removed as it has a too large maintenance overhead while not providing enough benefits. Please use 'firefox-unwrapped'" firefox-unwrapped; # Added 2026-09-28
   firefox-devedition-bin = warnAlias "`firefox-devedition-bin` is removed.  Please use `firefox-devedition` or `firefox-bin` instead." firefox-devedition; # Added 2025-06-06
+  firefox-devtools-mcp = firefox-mcp; # Added 2026-12-26
   firefox-esr-128 = throw "The Firefox 128 ESR series has reached its end of life. Upgrade to `firefox-esr` or `firefox-esr-140` instead."; # Added 2025-08-21
   firefox-esr-128-unwrapped = throw "The Firefox 128 ESR series has reached its end of life. Upgrade to `firefox-esr-unwrapped` or `firefox-esr-140-unwrapped` instead."; # Added 2025-08-21
   firefox-esr-140 = throw "The Firefox 140 ESR series has reached its end of life. Upgrade to `firefox-esr` or `firefox-esr-153` instead."; # Added 2026-09-28
