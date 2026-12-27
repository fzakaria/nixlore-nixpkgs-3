From: "Marco De Luca" <marcodl404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] topf: init at 0.7.0
Date: Sun, 27 Dec 2026 22:56:21 +0000
Message-ID: <608256.patch.5f9f7a6eaabd@nixpkgs.nixlore.dev>
In-Reply-To: <608256@nixpkgs.nixlore.dev>
References: <608256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608256/commits/5f9f7a6eaabd7ec7044ab693b7c12a4c7558e359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af18bce44d9562fc85950344b53401de6e36d908)
---
 pkgs/by-name/to/topf/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/to/topf/package.nix

diff --git a/pkgs/by-name/to/topf/package.nix b/pkgs/by-name/to/topf/package.nix
new file mode 100644
index 000000000000..6022e3f0cfe5
--- /dev/null
+++ b/pkgs/by-name/to/topf/package.nix
@@ -0,0 +1,49 @@
+{
+  buildGo127Module,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "topf";
+  version = "0.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "postfinance";
+    repo = "topf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m5g0W6ESPaw8ehFeO4Bm3RRB+cVlpa3IExI93U5JpqQ=";
+  };
+
+  vendorHash = "sha256-JK1QvB1gZuQ4wfgEnt94i9DiKgr5j47CDzCdS2/95vY=";
+
+  subPackages = [ "cmd/topf" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "CLI for managing Talos based Kubernetes clusters";
+    longDescription = ''
+      TOPF (Talos Orchestrator by PostFinance) manages Talos based
+      Kubernetes clusters. It provides functionality for bootstrapping
+      new clusters, resetting existing ones, and applying configuration
+      changes.
+    '';
+    homepage = "https://github.com/postfinance/topf";
+    changelog = "https://github.com/postfinance/topf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "topf";
+    maintainers = with lib.maintainers; [ mdnix ];
+  };
+})
