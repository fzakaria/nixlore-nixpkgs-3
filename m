From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] Add common.nix (not imported yet)
Date: Mon, 29 Apr 2019 13:44:24 +0000
Message-ID: <60423.patch.ad08abdc6077@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/ad08abdc6077877853fc076e176ede28738952cf
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/common.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/common.nix

diff --git a/pkgs/applications/editors/vscode/common.nix b/pkgs/applications/editors/vscode/common.nix
new file mode 100644
index 000000000000..3b08136a71df
--- /dev/null
+++ b/pkgs/applications/editors/vscode/common.nix
@@ -0,0 +1,13 @@
+{ stdenv, ... }:
+
+{
+  inherit (stdenv.hostPlatform) system;
+
+  plat = {
+    "i686-linux" = "linux-ia32";
+    "x86_64-linux" = "linux-x64";
+    "x86_64-darwin" = "darwin";
+  }.${system};
+
+  archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
+}
