From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-mcp: init at 0.7.1
Date: Tue, 01 Dec 2026 13:26:25 +0000
Message-ID: <596104.patch.8cf7a45bba0a@nixpkgs.nixlore.dev>
In-Reply-To: <596104@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104/commits/8cf7a45bba0a9ebd44758ae91bd499d817683d12
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-mcp/package.nix     | 53 +++++++++++++++++++
 .../pa/paperless-mcp/paperlessMCP-deps.json   | 42 +++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/pa/paperless-mcp/package.nix
 create mode 100644 pkgs/by-name/pa/paperless-mcp/paperlessMCP-deps.json

diff --git a/pkgs/by-name/pa/paperless-mcp/package.nix b/pkgs/by-name/pa/paperless-mcp/package.nix
new file mode 100644
index 000000000000..a6dfdd969d59
--- /dev/null
+++ b/pkgs/by-name/pa/paperless-mcp/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  nix-update-script,
+  runCommand,
+  testers,
+}:
+buildDotnetModule (finalAttrs: {
+  pname = "paperless-mcp";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "barryw";
+    repo = "PaperlessMCP";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UAu9G40prqWODTRACKp9ABLqtmlROkf+aCAruvPQy58=";
+  };
+
+  projectFile = "PaperlessMCP/PaperlessMCP.csproj";
+  nugetDeps = ./paperlessMCP-deps.json;
+
+  dotnet-sdk = dotnetCorePackages.dotnet_10.sdk;
+  dotnet-runtime = dotnetCorePackages.dotnet_10.aspnetcore;
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  # The versionCheckHook is not possible because there is no cli
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = runCommand "paperlessmcp-${finalAttrs.version}-tests" {
+      passthru.version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "grep -aoF '${finalAttrs.version}' ${finalAttrs.finalPackage}/lib/paperlessmcp/PaperlessMCP.dll | head -n1;";
+      };
+    } "ln -s ${finalAttrs.passthru.tests.version} $out";
+  };
+
+  meta = {
+    description = "Model Context Protocol server for Paperless-ngx document management";
+    homepage = "https://github.com/barryw/PaperlessMCP";
+    downloadPage = "https://github.com/barryw/PaperlessMCP";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "PaperlessMCP";
+  };
+})
diff --git a/pkgs/by-name/pa/paperless-mcp/paperlessMCP-deps.json b/pkgs/by-name/pa/paperless-mcp/paperlessMCP-deps.json
new file mode 100644
index 000000000000..ab5da5f89caf
--- /dev/null
+++ b/pkgs/by-name/pa/paperless-mcp/paperlessMCP-deps.json
@@ -0,0 +1,42 @@
+[
+  {
+    "pname": "Microsoft.Extensions.AI.Abstractions",
+    "version": "10.5.2",
+    "hash": "sha256-kSK5l1atATPnXheH9qTz40TviCfXMn09AMwMTEHlndA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Http.Polly",
+    "version": "10.0.8",
+    "hash": "sha256-zqdWEb/r8z3EQrR+oUxegOxLKY6Os2Jom00uk653akg="
+  },
+  {
+    "pname": "ModelContextProtocol",
+    "version": "1.4.0",
+    "hash": "sha256-Vb312w3QlbSyWQidBua52KQtaTI1Yy2yHWKgPMlZOqk="
+  },
+  {
+    "pname": "ModelContextProtocol.AspNetCore",
+    "version": "1.4.0",
+    "hash": "sha256-6iyCiEJjKqmE3bW4bYVhwsWNosNJoCF4Ky3V/+6USEk="
+  },
+  {
+    "pname": "ModelContextProtocol.Core",
+    "version": "1.4.0",
+    "hash": "sha256-VIEw1aXPPElUXYd3we3UmBU6tlsUhgYE8FeFiKgyV/4="
+  },
+  {
+    "pname": "Polly",
+    "version": "8.6.6",
+    "hash": "sha256-0BrOttCw+HQYB24Y2uMy2vo0P5/txUlhELC8FlyLKps="
+  },
+  {
+    "pname": "Polly.Core",
+    "version": "8.6.6",
+    "hash": "sha256-y6/a4OWrUlRfe0J8qdhBRmYRDi6K2y+kwhEVCIUOjvU="
+  },
+  {
+    "pname": "Polly.Extensions.Http",
+    "version": "3.0.0",
+    "hash": "sha256-m/DfApduj4LIW9cNjUGit703sMzMLz0MdG0VXQGdJoA="
+  }
+]
