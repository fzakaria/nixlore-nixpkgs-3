From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] concurrentqueue: init at 1.0.5
Date: Thu, 24 Dec 2026 09:17:02 +0000
Message-ID: <606826.patch.8ca0968e2389@nixpkgs.nixlore.dev>
In-Reply-To: <606826@nixpkgs.nixlore.dev>
References: <606826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606826/commits/8ca0968e2389683d343808bb0d27f8f532b1c368
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/co/concurrentqueue/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/concurrentqueue/package.nix

diff --git a/pkgs/by-name/co/concurrentqueue/package.nix b/pkgs/by-name/co/concurrentqueue/package.nix
new file mode 100644
index 000000000000..8d3cee90402a
--- /dev/null
+++ b/pkgs/by-name/co/concurrentqueue/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "concurrentqueue";
+  version = "1.0.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cameron314";
+    repo = "concurrentqueue";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8O+oSnMGA6LmwXPR54yAYKFqiv20lWBd7dXL7dA/+Gg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # The source already has a build/ directory with its own test makefile
+  cmakeBuildDir = "cmake-build";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast multi-producer, multi-consumer lock-free concurrent queue for C++11";
+    homepage = "https://github.com/cameron314/concurrentqueue";
+    changelog = "https://github.com/cameron314/concurrentqueue/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd2
+      boost
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.all;
+  };
+})
