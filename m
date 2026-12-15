From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knotless-claude-review: init at 0.22.0
Date: Tue, 15 Dec 2026 14:52:50 +0000
Message-ID: <602799.patch.dabf668f35c9@nixpkgs.nixlore.dev>
In-Reply-To: <602799@nixpkgs.nixlore.dev>
References: <602799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602799/commits/dabf668f35c93bd543f8cf0c0dc8761a7f4063f8
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Esteve Fernandez <esteve@apache.org>
---
 .../kn/knotless-claude-review/package.nix     | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/kn/knotless-claude-review/package.nix

diff --git a/pkgs/by-name/kn/knotless-claude-review/package.nix b/pkgs/by-name/kn/knotless-claude-review/package.nix
new file mode 100644
index 000000000000..e8ff7fb11d18
--- /dev/null
+++ b/pkgs/by-name/kn/knotless-claude-review/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  knotless,
+  makeBinaryWrapper,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "knotless-claude-review";
+  inherit (knotless) version src;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    nodejs
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # As upstream's deploy/build-client.sh ships it, with the knotless-mcp
+  # it reads pulls through from the same release
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 crates/knotless-agent/claude-review $out/libexec/knotless-claude-review
+    patchShebangs --host $out/libexec/knotless-claude-review
+    makeWrapper $out/libexec/knotless-claude-review $out/bin/knotless-claude-review \
+      --set-default KNOTLESS_MCP ${lib.getExe' knotless "knotless-mcp"}
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Review knotless pulls with Claude Code, for knotless-agent";
+    longDescription = ''
+      The command `knotless-agent review --command knotless-claude-review`
+      runs to review a pull with Claude Code. It needs `claude` on PATH, or
+      named by the CLAUDE environment variable.
+    '';
+    inherit (knotless.meta) homepage changelog license;
+    maintainers = [ lib.maintainers.esteve ];
+    mainProgram = "knotless-claude-review";
+  };
+})
