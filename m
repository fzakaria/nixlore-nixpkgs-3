From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stubble: init at 0-unstable-2026-12-12
Date: Mon, 28 Dec 2026 09:19:12 +0000
Message-ID: <608396.patch.86acc47f9121@nixpkgs.nixlore.dev>
In-Reply-To: <608396@nixpkgs.nixlore.dev>
References: <608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608396/commits/86acc47f9121f93d16feebd2a0a0d6b602da0cea
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: kimi-k3.1-pro
Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/st/stubble/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/st/stubble/package.nix

diff --git a/pkgs/by-name/st/stubble/package.nix b/pkgs/by-name/st/stubble/package.nix
new file mode 100644
index 000000000000..f1b909bc8f28
--- /dev/null
+++ b/pkgs/by-name/st/stubble/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+}:
+
+let
+  python = python3.withPackages (
+    ps: with ps; [
+      libfdt
+      pefile
+      pyelftools
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stubble";
+  version = "0-unstable-2026-12-12";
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
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
+    "PREFIX=$(out)"
+  ];
+
+  postPatch = ''
+    patchShebangs elf2efi.py stubblify hwids/finddtbs.py
+  '';
+
+  postInstall = ''
+    install -Dm755 hwids/finddtbs.py $out/share/stubble/finddtbs.py
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/stubblify --help >/dev/null
+    ${python.interpreter} -c 'import libfdt'
+    test -x $out/share/stubble/finddtbs.py
+    test -r $out/lib/stubble/stubble.efi
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "DTB-loading UEFI kernel stub and hardware-ID database";
+    homepage = "https://github.com/ubuntu/stubble";
+    license = with lib.licenses; [
+      lgpl21Plus
+      bsd0
+    ];
+    teams = [ lib.teams.boot-security ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "riscv64-linux"
+    ];
+    mainProgram = "stubblify";
+  };
+})
