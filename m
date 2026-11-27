From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] appimage-thumbnailer: init at 5.0.0
Date: Fri, 27 Nov 2026 15:31:15 +0000
Message-ID: <594228.patch.bba3a10aeb1d@nixpkgs.nixlore.dev>
In-Reply-To: <594228@nixpkgs.nixlore.dev>
References: <594228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594228/commits/bba3a10aeb1d339d85e3a844b8a63e313e5c1b3d
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/appimage-thumbnailer/package.nix       | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ap/appimage-thumbnailer/package.nix

diff --git a/pkgs/by-name/ap/appimage-thumbnailer/package.nix b/pkgs/by-name/ap/appimage-thumbnailer/package.nix
new file mode 100644
index 000000000000..02de7d9abb13
--- /dev/null
+++ b/pkgs/by-name/ap/appimage-thumbnailer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "appimage-thumbnailer";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "kem-a";
+    repo = "appimage-thumbnailer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dbJhIP2SMRLjr3M+hfvjptS8qlj7hE/aY8l4Wm9vImw=";
+  };
+
+  cargoHash = "sha256-0yUSctFqxCPuu+mu7WzWNUz9/SHbTqvlzZd/sr5+rCg=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zstd ];
+
+  postInstall = ''
+    mkdir -p $out/share/thumbnailers
+    substitute $src/appimage-thumbnailer.thumbnailer.in \
+      $out/share/thumbnailers/appimage-thumbnailer.thumbnailer \
+      --replace-fail @EXEC_PATH@ "$out/bin/appimage-thumbnailer" \
+      --replace-fail @TRYEXEC_PATH@ "$out/bin/appimage-thumbnailer"
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "freedesktop.org thumbnailer for AppImages";
+    homepage = "https://github.com/kem-a/appimage-thumbnailer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MuntasirSZN ];
+    platforms = lib.platforms.linux;
+    mainProgram = "appimage-thumbnailer";
+  };
+})
