From: "Suree33" <d@sur33.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gh-pr-todo: init at 0.4.0
Date: Sat, 28 Mar 2026 18:09:32 +0000
Message-ID: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
In-Reply-To: <504436@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436/commits/b30065a1b8a37af5880b74ffa6f700542bcce359
X-GitHub-Login: suree33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260328180932.zmNcV4-oHLRXTiDqDO2OT8pvVIIirzhFsqJ-IG1aVPY@z>

---
 pkgs/by-name/gh/gh-pr-todo/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-pr-todo/package.nix

diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
new file mode 100644
index 000000000000..cfa9632b397d
--- /dev/null
+++ b/pkgs/by-name/gh/gh-pr-todo/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-pr-todo";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Suree33";
+    repo = "gh-pr-todo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F1gPI2Qoebm3GdtsV4JyZqBQyJtjgNWV1IjA5RzK04s=";
+  };
+
+  vendorHash = "sha256-a+WKEWXC917SAOuOM6bGZuGHkvbwehNbo1tjhsjoAhE=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub CLI extension to extract TODO comments from pull request diffs";
+    homepage = "https://github.com/Suree33/gh-pr-todo";
+    changelog = "https://github.com/Suree33/gh-pr-todo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ suree33 ];
+    mainProgram = "gh-pr-todo";
+  };
+})
