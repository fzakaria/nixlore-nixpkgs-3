From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] navidromePlugins.oidc-plugin: init at 0.0.1
Date: Sat, 19 Dec 2026 21:37:40 +0000
Message-ID: <604810.patch.90ef67f11ca8@nixpkgs.nixlore.dev>
In-Reply-To: <604810@nixpkgs.nixlore.dev>
References: <604810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604810/commits/90ef67f11ca8c33d9ca6775582e94b447e93c2d5
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213740.AKMIc6L_5TsLhBYyXBFajg8XtiO-6wB3sZR8RNRhZvM@z>

---
 .../navidrome/plugins/oidc-plugin/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/oidc-plugin/package.nix
new file mode 100644
index 000000000000..3fbed5d988dc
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
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "navidrome";
+    repo = "oidc-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2wgcAmKHQl3Et2tAMf6VJa6hF6NE3nAQfMUBLi9K5mA=";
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
