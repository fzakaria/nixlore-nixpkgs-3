From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maki: init at 0.8.3
Date: Mon, 28 Dec 2026 20:53:37 +0000
Message-ID: <608661.patch.648969094dcd@nixpkgs.nixlore.dev>
In-Reply-To: <608661@nixpkgs.nixlore.dev>
References: <608661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608661/commits/648969094dcd9c079304acad5172cfc2b6064842
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maki/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ma/maki/package.nix

diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
new file mode 100644
index 000000000000..e09431bcee94
--- /dev/null
+++ b/pkgs/by-name/ma/maki/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+  aws-lc,
+  cmake,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "maki";
+  version = "0.8.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tontinton";
+    repo = "maki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XdIMnGp9QJDPXyKjzxdaKPBIJCWmj2P90MdvjM02knE=";
+  };
+
+  cargoHash = "sha256-KBgRS70sL0gACnl8+7+D2+AEVdVbnS9hWTFBWbvl6wQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    zstd
+    aws-lc
+  ];
+
+  env.MAKI_DISABLE_UPDATE = "1";
+
+  useNextest = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An efficient AI coding agent extendable by neovim-like Lua plugins";
+    homepage = "https://github.com/tontinton/maki";
+    changelog = "https://github.com/tontinton/maki/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      iv-nn
+      kpbaks
+    ];
+    mainProgram = "maki";
+  };
+})
