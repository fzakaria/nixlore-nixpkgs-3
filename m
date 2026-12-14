From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-atcr: init at 0.1.4
Date: Mon, 14 Dec 2026 16:23:21 +0000
Message-ID: <602378.patch.d76329313ed4@nixpkgs.nixlore.dev>
In-Reply-To: <602378@nixpkgs.nixlore.dev>
References: <602378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602378/commits/d76329313ed4745a68c5e37a1c3a83f516024123
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docker-credential-atcr/package.nix     | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-credential-atcr/package.nix

diff --git a/pkgs/by-name/do/docker-credential-atcr/package.nix b/pkgs/by-name/do/docker-credential-atcr/package.nix
new file mode 100644
index 000000000000..f0ed2cd6be51
--- /dev/null
+++ b/pkgs/by-name/do/docker-credential-atcr/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromTangled,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "docker-credential-atcr";
+  version = "0.1.4";
+  __structuredAttrs = true;
+
+  src = fetchFromTangled {
+    did = "did:plc:e3kzdezk5gsirzh7eoqplc64";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rNgJLVORS3OtvK7LwFMApDK+UDGgNmbCX+xg607/aY0=";
+  };
+
+  vendorHash = "sha256-sTAq3SBtCo/AFarpPist8S2xsqyuMRkQyfx18P3B/Hs=";
+
+  subPackages = [ "cmd/credential-helper" ];
+
+  env = {
+    CGO_ENABLED = 0;
+    GOWORK = "off";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv $out/bin/credential-helper $out/bin/docker-credential-atcr
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd docker-credential-atcr \
+      --bash <($out/bin/docker-credential-atcr completion bash) \
+      --fish <($out/bin/docker-credential-atcr completion fish) \
+      --zsh <($out/bin/docker-credential-atcr completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Docker credential helper for ATCR, the ATProto Container Registry";
+    homepage = "https://atcr.io";
+    downloadPage = "https://tangled.org/evan.jarrett.net/at-container-registry";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    mainProgram = "docker-credential-atcr";
+  };
+})
