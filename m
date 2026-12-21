From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clampazzo: init at 0.2.0-unstable-2026-12-11
Date: Mon, 21 Dec 2026 02:28:44 +0000
Message-ID: <605319.patch.3d85d62714c1@nixpkgs.nixlore.dev>
In-Reply-To: <605319@nixpkgs.nixlore.dev>
References: <605319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605319/commits/3d85d62714c12ce6dbafadde6314d02773b6eb28
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clampazzo/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cl/clampazzo/package.nix

diff --git a/pkgs/by-name/cl/clampazzo/package.nix b/pkgs/by-name/cl/clampazzo/package.nix
new file mode 100644
index 000000000000..6ccf940e44bc
--- /dev/null
+++ b/pkgs/by-name/cl/clampazzo/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  just,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clampazzo";
+  version = "0.2.0-unstable-2026-12-11";
+
+  src = fetchFromGitLab {
+    owner = "nura";
+    repo = "clampazzo";
+    # TODO: use next tagged release
+    #tag = finalAttrs.version;
+    rev = "8b55655eb71ecd4ec2a5dfb95111f4a630d81e57";
+    hash = "sha256-lXYdXoxLq0aXuSKf3zHuXUm8OEUoAIyKJInm0eoUEus=";
+    domain = "gitlab.nura.eco";
+  };
+
+  cargoHash = "sha256-kzhB5QXoTdwrIAniJiupRKwCpgtCesqgy3M0+4rQsAg=";
+
+  nativeBuildInputs = [
+    just
+  ];
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+  ];
+
+  #passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://gitlab.nura.eco/nura/clampazzo/";
+    description = "Terminal for the COSMIC Desktop Environment";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.ninelore ];
+    platforms = lib.platforms.linux;
+  };
+})
