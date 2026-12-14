From: "Alexander Stage" <abs@stubbe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xilo: init at 2.0.5
Date: Mon, 14 Dec 2026 20:20:21 +0000
Message-ID: <602465.patch.8dd5aa14a904@nixpkgs.nixlore.dev>
In-Reply-To: <602465@nixpkgs.nixlore.dev>
References: <602465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602465/commits/8dd5aa14a904ba95ac44730a2571727febf2a314
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xi/xilo/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/xi/xilo/package.nix

diff --git a/pkgs/by-name/xi/xilo/package.nix b/pkgs/by-name/xi/xilo/package.nix
new file mode 100644
index 000000000000..b6fedb21cd74
--- /dev/null
+++ b/pkgs/by-name/xi/xilo/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  withServer ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "xilo";
+  version = "2.0.5";
+
+  src = fetchFromGitHub {
+    owner = "stubbedev";
+    repo = "xilo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TYyxdVJkHD2nEPFCkLoCAlVOB/G/x6mVFhGW1r/dD4k=";
+  };
+
+  # templui is imported only from the views `templ generate` writes, which a
+  # vendor/ tree built before generation would miss.
+  proxyVendor = true;
+  vendorHash = "sha256-ZbMC8YXplrhJLWzgZFhVmf7HwYu4liUSqglhl1f59Is=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "cmd/xilo" ];
+
+  # Client-only build without `xilo serve` and the admin UI.
+  tags = lib.optionals (!withServer) [ "noserver" ];
+
+  # The templ views are generated, not committed; templ comes from go.mod's
+  # tool directive so its output matches the runtime library it pins.
+  preBuild = lib.optionalString withServer ''
+    go tool templ generate
+  '';
+
+  overrideModAttrs = _: { preBuild = null; };
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted Nix binary cache with chunk-level deduplication";
+    homepage = "https://github.com/stubbedev/xilo";
+    changelog = "https://github.com/stubbedev/xilo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stubbedev ];
+    mainProgram = "xilo";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd;
+  };
+})
