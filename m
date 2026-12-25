From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] metallb-controller: init at 0.16.2
Date: Fri, 25 Dec 2026 15:07:43 +0000
Message-ID: <607251.patch.ff3626263098@nixpkgs.nixlore.dev>
In-Reply-To: <607251@nixpkgs.nixlore.dev>
References: <607251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607251/commits/ff36262630984bbe510b4838200fc038ff7cf164
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-6
---
 .../by-name/me/metallb-controller/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/me/metallb-controller/package.nix

diff --git a/pkgs/by-name/me/metallb-controller/package.nix b/pkgs/by-name/me/metallb-controller/package.nix
new file mode 100644
index 000000000000..54d86883641b
--- /dev/null
+++ b/pkgs/by-name/me/metallb-controller/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "metallb-controller";
+  version = "0.16.2";
+
+  src = fetchFromGitHub {
+    owner = "metallb";
+    repo = "metallb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qpBKtz6i4hrEwWcDeUyui7DT/nlHoBOxxTrM3BDOIFU=";
+  };
+
+  vendorHash = "sha256-1ogy7I3B+uzmJF17AY1hfLNzrRJNKnPnFQw2o3LZG9c=";
+
+  subPackages = [ "controller" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubernetes controller that assigns IP addresses to `LoadBalancer` services";
+    homepage = "https://metallb.io";
+    changelog = "https://metallb.io/release-notes/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kiara ];
+    mainProgram = "controller";
+    platforms = lib.platforms.linux;
+  };
+})
