From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.xemu: init at 0-unstable-2026-12-23
Date: Tue, 29 Dec 2026 20:43:58 +0000
Message-ID: <609104.patch.df60448bbf53@nixpkgs.nixlore.dev>
In-Reply-To: <609104@nixpkgs.nixlore.dev>
References: <609104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609104/commits/df60448bbf5378d28225bf51e9e0db3dc293ef25
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/xemu.nix        | 143 ++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |   2 +
 2 files changed, 145 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/xemu.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/xemu.nix b/pkgs/by-name/li/libretroPackages/cores/xemu.nix
new file mode 100644
index 000000000000..e7b483f9da6e
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/xemu.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  cacert,
+  cmake,
+  dsp56300,
+  fetchFromGitHub,
+  git,
+  glib,
+  glslang,
+  libepoxy,
+  libpcap,
+  libsamplerate,
+  libslirp,
+  meson,
+  mkLibretroCore,
+  ninja,
+  perl,
+  pixman,
+  pkg-config,
+  python3Packages,
+  tomlplusplus,
+  unstableGitUpdater,
+  vulkan-headers,
+  vulkan-loader,
+  which,
+  xxhash,
+}:
+mkLibretroCore {
+  core = "xemu";
+  version = "0-unstable-2026-12-23";
+
+  src = fetchFromGitHub {
+    owner = "WizzardSK";
+    repo = "xemu-libretro";
+    rev = "ba39f0c272d970ffe3b82b47f65e2673fca9cd1f";
+    hash = "sha256-D/AjJmsg0rfP0dE2t5g+mSbXRsCqhhuBGbFS77gAz5g=";
+
+    nativeBuildInputs = [
+      git
+      meson
+    ];
+    # Also fetch the Meson subprojects. It reports the ones without a meson.build as failed
+    postFetch = ''
+      cd "$out"
+      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+
+      meson subprojects download \
+        SPIRV-Reflect VulkanMemoryAllocator berkeley-softfloat-3 berkeley-testfloat-3 genconfig \
+        keycodemapdb libchdr nlohmann_json nv2a_vsh_cpu volk || true
+      find subprojects -type d -name .git -prune -execdir rm -r {} +
+    '';
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    perl
+    pkg-config
+    python3Packages.distlib
+    python3Packages.python
+    python3Packages.pyyaml
+    which
+  ];
+
+  extraBuildInputs = [
+    dsp56300
+    glib
+    glslang
+    libepoxy
+    libsamplerate
+    libslirp
+    pixman
+    tomlplusplus
+    vulkan-headers
+    vulkan-loader
+    xxhash
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libpcap ];
+
+  postPatch = ''
+    patchShebangs scripts
+
+    # Upstream takes these headers from Homebrew
+    substituteInPlace meson.build \
+      --replace-fail "brew.found()" "true" \
+      --replace-fail "run_command(brew, '--prefix', 'vulkan-headers'" "run_command('echo', '${vulkan-headers}'"
+
+    # Use the shared glslang, as the standalone emulator does
+    substituteInPlace meson.build \
+      --replace-fail "if get_option('libretro') and host_os != 'android' and host_os != 'darwin'" "if false"
+
+    substituteInPlace scripts/xemu-version.py \
+      --replace-fail "datetime.utcnow()" "datetime.utcfromtimestamp($SOURCE_DATE_EPOCH)"
+
+    # These game patches have no license. Users can still add them to system/xemu/patches
+    for table in \
+      ui/libretro-bundled-patches.h:LibretroBundledPatch:libretro_bundled_patches \
+      ui/libretro-jay-patches.h:LibretroJayPatch:libretro_jay_patches; do
+      IFS=: read -r file type name <<< "$table"
+      sed -i "/^static const unsigned char/,\$d" "$file"
+      echo "static const $type $name[] = { };" >> "$file"
+    done
+  '';
+
+  dontUseCmakeConfigure = true;
+  dontUseMesonConfigure = true;
+  dontUseNinjaBuild = true;
+
+  configureFlags = [
+    "--target-list=i386-softmmu"
+    "--disable-strip"
+    "--disable-werror"
+    "--extra-cflags=-DXBOX=1"
+    "-Dlibretro=true"
+    "-Db_staticpic=true"
+    "-Dpipewire=disabled"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-cocoa"
+    "--extra-cflags=-Wno-error=incompatible-pointer-types" # size_t is not VkDeviceSize there
+  ];
+
+  makefile = "Makefile";
+  preBuild = "cd build";
+  buildFlags = [ "xemu_libretro${stdenv.hostPlatform.extensions.sharedLibrary}" ];
+
+  passthru.updateScript = unstableGitUpdater {
+    branch = "libretro";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of xemu, the original Xbox emulator, to libretro";
+    homepage = "https://github.com/WizzardSK/xemu-libretro";
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3Plus # hakuX game patches
+      mit # xemu-dashboard hard disk image
+    ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index def23308ae76..0fa5549aad3a 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -267,5 +267,7 @@ lib.makeScope newScope (self: {
 
   x1 = self.callPackage ./cores/x1.nix { };
 
+  xemu = self.callPackage ./cores/xemu.nix { };
+
   yabause = self.callPackage ./cores/yabause.nix { };
 })
