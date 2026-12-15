From: "Harsh Sharma" <harsh@codelif.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pawbar: init at 0.1.2
Date: Tue, 15 Dec 2026 11:22:37 +0000
Message-ID: <602729.patch.5fd9e41370cf@nixpkgs.nixlore.dev>
In-Reply-To: <602729@nixpkgs.nixlore.dev>
References: <602729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602729/commits/5fd9e41370cf1bf42cb1307fa859b28827e30be4
X-GitHub-Login: codelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215112237.MEf_4mj-MFaKWfeNzZudOklY26qFD1XQ-zFpH5Z2E5E@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pa/pawbar/package.nix | 121 +++++++++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/pa/pawbar/package.nix

diff --git a/pkgs/by-name/pa/pawbar/package.nix b/pkgs/by-name/pa/pawbar/package.nix
new file mode 100644
index 000000000000..de6d2a1443dd
--- /dev/null
+++ b/pkgs/by-name/pa/pawbar/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  makeWrapper,
+  patchelf,
+  freetype,
+  fontconfig,
+  harfbuzz,
+  makeFontsConf,
+  dejavu_fonts,
+  kitty,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  # dlopened at runtime, so nothing records them in the rpath
+  fontLibs = [
+    freetype
+    fontconfig
+    harfbuzz
+  ];
+in
+buildGoModule (finalAttrs: {
+  pname = "pawbar";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nekorg";
+    repo = "pawbar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sVkRc0xHou6vPYFei+Kxvg4en7EbW9r4ZTq3vfHaBEU=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-zgJQQPk+xSja1r3LvdcTFJF4GKM7TNqYyXFQy3d3SCI=";
+
+  cargoRoot = "native/resvg";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-RYk+iCtWJLG5oxWVXv8j1tXVWZW5nzvNxC+VBpk5BIY=";
+  };
+
+  overrideModAttrs = oa: {
+    nativeBuildInputs = lib.subtractLists [ rustPlatform.cargoSetupHook ] oa.nativeBuildInputs;
+    preBuild = "";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    makeWrapper
+    patchelf
+  ];
+
+  # the freestanding panel holder has no libc to back a stack protector
+  hardeningDisable = [ "stackprotector" ];
+
+  # its own module, built through the replace in go.mod
+  excludedPackages = [ "vaxis" ];
+  tags = [
+    "kittyonly"
+    "netgo"
+  ];
+  ldflags = [ "-X github.com/nekorg/pawbar/cmd.version=v${finalAttrs.version}" ];
+  env.GOFLAGS = "-buildmode=pie";
+
+  preBuild = ''
+    make resvg hold
+    export CGO_LDFLAGS="$PWD/native/resvg/target/release/libpawbar_resvg.a"
+  '';
+
+  preCheck = ''
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath fontLibs}
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}
+  '';
+
+  postInstall = ''
+    install -Dm644 docs/examples/pawbar.yaml -t $out/share/doc/pawbar/examples
+  '';
+
+  # after fixup's rpath shrinking, which would drop the dlopened libs
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath fontLibs} $out/bin/.pawbar-wrapped
+  '';
+
+  # a kitty already on PATH wins, nixpkgs' one is the fallback
+  preFixup = ''
+    wrapProgram $out/bin/pawbar --suffix PATH : ${lib.makeBinPath [ kitty ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Status bar made of kitty windows";
+    homepage = "https://github.com/nekorg/pawbar";
+    changelog = "https://github.com/nekorg/pawbar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ codelif ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "pawbar";
+  };
+})
