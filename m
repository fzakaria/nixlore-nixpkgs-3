From: "stinmark" <austinemark254@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linktui: init at 2
Date: Sat, 05 Dec 2026 13:45:12 +0000
Message-ID: <597935.patch.fb93b2397446@nixpkgs.nixlore.dev>
In-Reply-To: <597935@nixpkgs.nixlore.dev>
References: <597935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597935/commits/fb93b239744637f54bb80e4ace0e5f36159c40bc
X-GitHub-Login: stinmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linktui/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/linktui/package.nix

diff --git a/pkgs/by-name/li/linktui/package.nix b/pkgs/by-name/li/linktui/package.nix
new file mode 100644
index 000000000000..33fa2c8dedf0
--- /dev/null
+++ b/pkgs/by-name/li/linktui/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "linktui";
+  version = "2";
+
+  src = fetchFromGitHub {
+    owner = "stinmark";
+    repo = "linktui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uLZWuMT8RvXxu7lAVRYZYexRI5mRRzAlB7fPmOaWzYg=";
+  };
+
+  vendorHash = "sha256-pwDTclvZJ0K5EcK/jhYsuMIktgwSn9WHHOl/ptDVPUc=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "TUI based Wi-Fi, Bluetooth and VPN manager for Linux";
+    homepage = "https://github.com/stinmark/linktui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stinmark ];
+    mainProgram = "linktui";
+    platforms = lib.platforms.linux;
+  };
+})
