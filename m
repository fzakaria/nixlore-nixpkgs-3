From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.oidc-plugin: init at 0.0.2
Date: Sun, 27 Dec 2026 11:02:52 +0000
Message-ID: <607997.patch.5a043c85c84f@nixpkgs.nixlore.dev>
In-Reply-To: <607997@nixpkgs.nixlore.dev>
References: <607997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607997/commits/5a043c85c84f6ee3e8a0ace77366fe60ec117057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 435e2b14446be3b8fc550bc1f5e4a4cf3e71cb84)
---
 .../navidrome/plugins/oidc-plugin/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix
new file mode 100644
index 000000000000..bf976851cbb2
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNavidromeGoPlugin,
+}:
+
+buildNavidromeGoPlugin (finalAttrs: {
+  pname = "oidc-plugin";
+  bundleName = "oidc-login";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "navidrome";
+    repo = "oidc-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZGWuY3bh0eW/k5uEyPbKkk6N3FGbtdARsUp2+v9K5pI=";
+  };
+
+  vendorHash = "sha256-eIgQWLy17PsrQa19WiHGTPkB9NYS3fherahiWF9NA0A=";
+
+  doCheck = true;
+
+  meta = {
+    changelog = "https://github.com/navidrome/oidc-plugin/releases/tag/v${finalAttrs.version}";
+    description = "Sign in to Navidrome with OpenID Connect identity providers";
+    homepage = "https://github.com/navidrome/oidc-plugin";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
