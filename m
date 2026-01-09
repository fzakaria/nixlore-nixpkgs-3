From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-jsonstruct: init at 3.4.0
Date: Fri, 09 Jan 2026 19:44:11 +0000
Message-ID: <478498.patch.b176a1c02e62@nixpkgs.nixlore.dev>
In-Reply-To: <478498@nixpkgs.nixlore.dev>
References: <478498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478498/commits/b176a1c02e62b76366fa8ea863b2121c1291e981
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-jsonstruct/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/go-jsonstruct/package.nix

diff --git a/pkgs/by-name/go/go-jsonstruct/package.nix b/pkgs/by-name/go/go-jsonstruct/package.nix
new file mode 100644
index 000000000000..16634930569f
--- /dev/null
+++ b/pkgs/by-name/go/go-jsonstruct/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "go-jsonstruct";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "twpayne";
+    repo = "go-jsonstruct";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vxv+UX4nrzDCqABazqYCSPt7qV1pW3ZEkScX9dibzT8=";
+  };
+
+  vendorHash = "sha256-7kwJh0PFrfeXeXx16Sgfq8xsVCjD9GWjQ/7cSNg3SAc=";
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Go struct generator from JSON or YAML";
+    homepage = "https://github.com/twpayne/go-jsonstruct";
+    changelog = "https://github.com/twpayne/go-jsonstruct/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "gojsonstruct";
+  };
+})
