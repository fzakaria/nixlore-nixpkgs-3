From: "teheidoma" <teheidoma@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signoz-mcp-server: init at 1.3.0
Date: Mon, 28 Dec 2026 04:11:45 +0000
Message-ID: <608345.patch.0949a52c353f@nixpkgs.nixlore.dev>
In-Reply-To: <608345@nixpkgs.nixlore.dev>
References: <608345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608345/commits/0949a52c353fbd77d3286e1ccfd5851f953e3fb7
X-GitHub-Login: teheidoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signoz-mcp-server/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/si/signoz-mcp-server/package.nix

diff --git a/pkgs/by-name/si/signoz-mcp-server/package.nix b/pkgs/by-name/si/signoz-mcp-server/package.nix
new file mode 100644
index 000000000000..55cbc06eb134
--- /dev/null
+++ b/pkgs/by-name/si/signoz-mcp-server/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "signoz-mcp-server";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "SigNoz";
+    repo = "signoz-mcp-server";
+    rev = "v${version}";
+    hash = "sha256-das0e27nm94M+ZctANgdvOHTo/bsbpnglZbdMc9tfAk=";
+  };
+
+  vendorHash = "sha256-OxfaStD5Wy9Q1BUvsJ7tiZrqt9kPaCV6YRpTZyRWPj4=";
+
+  subPackages = ["cmd/server"];
+
+  postInstall = ''
+    mv "$out/bin/server" "$out/bin/signoz-mcp-server"
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/SigNoz/signoz-mcp-server/pkg/version.Version=v${version}'"
+  ];
+
+  # keep release version ldflags out of test binaries (tests expect the default "dev" version)
+  checkFlags = [
+    "-ldflags="
+  ];
+
+  meta = {
+    description = "MCP server for SigNoz";
+    homepage = "https://github.com/SigNoz/signoz-mcp-server";
+    license = lib.licenses.asl20;
+    mainProgram = "signoz-mcp-server";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = ["teheidoma"];
+  };
+}
