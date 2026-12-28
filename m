From: "rootile" <git@rootile.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midi-mixer-rs: init at 0.2.0
Date: Mon, 28 Dec 2026 20:38:04 +0000
Message-ID: <608650.patch.c2b1bf1e0321@nixpkgs.nixlore.dev>
In-Reply-To: <608650@nixpkgs.nixlore.dev>
References: <608650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608650/commits/c2b1bf1e032170deb3cb80d081c61013069c5ff8
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/midi-mixer-rs/package.nix | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/mi/midi-mixer-rs/package.nix

diff --git a/pkgs/by-name/mi/midi-mixer-rs/package.nix b/pkgs/by-name/mi/midi-mixer-rs/package.nix
new file mode 100644
index 000000000000..07d516b3a2e4
--- /dev/null
+++ b/pkgs/by-name/mi/midi-mixer-rs/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  libxkbcommon,
+  pipewire,
+  vulkan-loader,
+  stdenv,
+  alsa-lib,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "midi-mixer-rs";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "rootile";
+    repo = "midi-mixer-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uYxSSG99wjTBr/HSvHuxxyMNhYP1WbDfZlO6aNO81DU=";
+  };
+
+  cargoHash = "sha256-MCzyzzr5ioMAtSev3IBcYNbqNv+NSjTKZI4aC5fpbOE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    pipewire
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Use a MIDI device to change the volume of your applications";
+    homepage = "https://codeberg.org/rootile/midi-mixer-rs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rootile ];
+    mainProgram = "midi-mixer-rs";
+  };
+})
