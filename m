From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stubble: init at 0-unstable-2026-12-13
Date: Thu, 31 Dec 2026 00:44:45 +0000
Message-ID: <609649.patch.d6949526ee22@nixpkgs.nixlore.dev>
In-Reply-To: <609649@nixpkgs.nixlore.dev>
References: <609649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609649/commits/d6949526ee22b7777c4c48be81ff1e2ecbee86d7
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/st/stubble/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/st/stubble/package.nix

diff --git a/pkgs/by-name/st/stubble/package.nix b/pkgs/by-name/st/stubble/package.nix
new file mode 100644
index 000000000000..90e7acbca3d8
--- /dev/null
+++ b/pkgs/by-name/st/stubble/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+let
+  python = buildPackages.python3.withPackages (
+    ps: with ps; [
+      libfdt
+      pefile
+      pyelftools
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stubble";
+  version = "0-unstable-2026-12-13";
+
+  src = fetchFromGitHub {
+    owner = "ubuntu";
+    repo = "stubble";
+    rev = "b5bc8bad571e59428b7770d87537876d3cb81cc6";
+    hash = "sha256-t+MZcfYPT8cwoC6GvHZXjM+77gToQtz2i5aXSw+HSuE=";
+  };
+
+  nativeBuildInputs = [ python ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
+    "PREFIX=$(out)"
+  ];
+
+  postPatch = ''
+    patchShebangs elf2efi.py stubblify hwids/finddtbs.py
+    substituteInPlace stubblify \
+      --replace-fail '{{PROJECT_VERSION}}' '${finalAttrs.version}' \
+      --replace-fail '{{VERSION_TAG}}' '${finalAttrs.src.rev}'
+  '';
+
+  postInstall = ''
+    install -Dm755 hwids/finddtbs.py $out/share/stubble/finddtbs.py
+    install -d $out/libexec/stubble
+    ln -s ../../share/stubble/finddtbs.py $out/libexec/stubble/finddtbs.py
+    install -Dm644 README.md $out/share/doc/stubble/README.md
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "DTB-loading UEFI kernel stub, hardware-ID database, and image-building utilities";
+    homepage = "https://github.com/ubuntu/stubble";
+    license = with lib.licenses; [
+      lgpl21Plus
+      bsd0
+    ];
+    maintainers = [ lib.maintainers.dmfrpro ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "riscv64-linux"
+    ];
+    mainProgram = "stubblify";
+  };
+})
