From: "Alexander Stage" <abs@stubbe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xilo: init at 2.0.10
Date: Mon, 14 Dec 2026 20:20:21 +0000
Message-ID: <602465.patch.eb2d7bd0ed6d@nixpkgs.nixlore.dev>
In-Reply-To: <602465@nixpkgs.nixlore.dev>
References: <602465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602465/commits/eb2d7bd0ed6d586f2457f19b2d02cf7c4b5fcb72
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xi/xilo/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/xi/xilo/package.nix

diff --git a/pkgs/by-name/xi/xilo/package.nix b/pkgs/by-name/xi/xilo/package.nix
new file mode 100644
index 000000000000..d38da8896065
--- /dev/null
+++ b/pkgs/by-name/xi/xilo/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  templ,
+  versionCheckHook,
+  nix-update-script,
+  withServer ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "xilo";
+  version = "2.0.10";
+
+  src = fetchFromGitHub {
+    owner = "stubbedev";
+    repo = "xilo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R3K/HF9l3H4EZUY0Mpro9rvNFIdWvlmourKiPpr+Shc=";
+  };
+
+  # templui is imported only from the views `templ generate` writes, which a
+  # vendor/ tree built before generation would miss.
+  proxyVendor = true;
+  vendorHash = "sha256-o9HNzNXlwlMLJfOUJengyLJtDCJef6m/rYhZLpQ5YpM=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "cmd/xilo" ];
+
+  # Client-only build without `xilo serve` and the admin UI.
+  tags = lib.optionals (!withServer) [ "noserver" ];
+
+  nativeBuildInputs = lib.optionals withServer [ templ ];
+
+  # The templ views are generated, not committed.
+  preBuild = lib.optionalString withServer ''
+    templ generate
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
