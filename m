From: "Niklas Ravnsborg" <niklasravnsborg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-pr-artifact: init at 0.5.1
Date: Sat, 19 Dec 2026 17:36:37 +0000
Message-ID: <604740.patch.684a3808949b@nixpkgs.nixlore.dev>
In-Reply-To: <604740@nixpkgs.nixlore.dev>
References: <604740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604740/commits/684a3808949b680bda859229cc2955ddae1f0203
X-GitHub-Login: niklasravnsborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gh/gh-pr-artifact/package.nix | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-pr-artifact/package.nix

diff --git a/pkgs/by-name/gh/gh-pr-artifact/package.nix b/pkgs/by-name/gh/gh-pr-artifact/package.nix
new file mode 100644
index 000000000000..6b000a842c6f
--- /dev/null
+++ b/pkgs/by-name/gh/gh-pr-artifact/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGo127Module,
+  nix-update-script,
+  installAgentSkills,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "gh-pr-artifact";
+  version = "0.5.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-pr-artifact";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dhGbMOHe7HMd13Tw+r9sNnRVd/uQ0Awl8AHurOLXfho=";
+  };
+
+  vendorHash = "sha256-LBa/sMpbPbgMGct6BkKrjWm6QEHM/9PDikChx+ZNSKs=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installAgentSkills
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub CLI extension to publish Markdown and HTML reports to pull requests";
+    homepage = "https://github.com/github/gh-pr-artifact";
+    changelog = "https://github.com/github/gh-pr-artifact/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ niklasravnsborg ];
+    mainProgram = "gh-pr-artifact";
+  };
+})
