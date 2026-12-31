From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] cdxgen-golem: init at 4.7.2
Date: Thu, 31 Dec 2026 09:48:53 +0000
Message-ID: <609763.patch.99c4a00f40a2@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/99c4a00f40a22ec1336974c69b51eee6a859948e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/cd/cdxgen-golem/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/cd/cdxgen-golem/package.nix

diff --git a/pkgs/by-name/cd/cdxgen-golem/package.nix b/pkgs/by-name/cd/cdxgen-golem/package.nix
new file mode 100644
index 000000000000..06f381e2b3bd
--- /dev/null
+++ b/pkgs/by-name/cd/cdxgen-golem/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cdxgen-golem";
+  version = "4.7.2";
+
+  src = fetchFromGitHub {
+    owner = "cdxgen";
+    repo = "cdxgen-plugins-bin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cxm/RQzmE5bRBtAetHcckx16h82sxLdyNnRZaH2NttI=";
+  };
+
+  modRoot = "thirdparty/golem";
+  vendorHash = "sha256-4Moyok5jx/F041NV6km3YithUVSVGHggBZW1/jJN7Gk=";
+
+  subPackages = [ "cmd/golem" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/golem $out/bin/cdxgen-golem
+  '';
+
+  # offline_test.go starts an httptest loopback server.
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Go source analysis engine emitting call graphs and data-flow slices for cdxgen and dep-scan";
+    homepage = "https://github.com/cdxgen/cdxgen-plugins-bin/tree/main/thirdparty/golem";
+    changelog = "https://github.com/cdxgen/cdxgen-plugins-bin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "cdxgen-golem";
+  };
+})
