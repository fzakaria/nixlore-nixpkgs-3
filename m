From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] yaziPlugins.vague: init at 0-unstable-2026-07-23
Date: Sat, 02 Jan 2027 14:10:41 +0000
Message-ID: <610635.patch.674b54968115@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/674b549681154c0bd3abf8188acc120d39171fdb
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../by-name/ya/yazi/plugins/vague/default.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/vague/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/vague/default.nix b/pkgs/by-name/ya/yazi/plugins/vague/default.nix
new file mode 100644
index 000000000000..3000f177c18e
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/vague/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "vague.yazi";
+  version = "0-unstable-2026-07-23";
+
+  src = fetchFromGitHub {
+    owner = "vague-theme";
+    repo = "vague.yazi";
+    rev = "b44fd1d80938e9bae3f7d9314bee27f075ffa260";
+    hash = "sha256-+OtyTDX9z0+IhrLa7gMVdP6yb/aOHgmKombMMzfori4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Vague theme for Yazi";
+    homepage = "https://github.com/vague-theme/vague.yazi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vimlinuz ];
+  };
+}
