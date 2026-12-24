From: "nima" <113363856+nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.icloud3: init at 3.8.4
Date: Thu, 24 Dec 2026 12:48:48 +0000
Message-ID: <606894.patch.e09b26c2b3be@nixpkgs.nixlore.dev>
In-Reply-To: <606894@nixpkgs.nixlore.dev>
References: <606894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606894/commits/e09b26c2b3be8b1259fe22c31412b539a2df19c1
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/icloud3/package.nix     | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/icloud3/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
new file mode 100644
index 000000000000..af6f654cc281
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  curl-cffi,
+  fetchFromGitHub,
+  fido2,
+  srp,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "gcobb321";
+  domain = "icloud3";
+  version = "3.8.4";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "icloud3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DF8Zhit9+p9Iu6lzwPvJbsXfbAsAUHhY5j2bM2yZeoc=";
+  };
+
+  dependencies = [
+    curl-cffi
+    fido2
+    srp
+  ];
+
+  meta = {
+    changelog = "https://github.com/gcobb321/icloud3/releases/tag/${finalAttrs.src.tag}";
+    description = "Advanced Apple device tracker for Home Assistant";
+    homepage = "https://github.com/gcobb321/icloud3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
