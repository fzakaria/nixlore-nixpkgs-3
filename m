From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sun, 11 Oct 2026 06:53:24 +0000
Message-ID: <572500.r5482234150@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#pullrequestreview-5482234150
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011065324.CTx3g81Nl1GAxjwaBYq67-Xwbe8O_O3TXnp0Z7Zo9TU@z>

@starcraft66
Sorry for weird style review.
I think these are missing.
But I'm still in testing so I cannot say "THESE ARE REQUIRED 100%".

1. Cloud Hypervisor config point to a non-existent binary. Additionaly, it's missing in aacrh 64. Require CLHBINDIR and CLHCMD in makeFlags
2. aarch64 firmware path.
3. fix hardcoded `/usr/sbin/useradd` which does not exist in nixos
4. fix dragonball on aarch64 cannot see root disk(which will be fix in upstream. temporal solution).

Here is my own derivation I tried before this PR. Be notice that, this is also not perfect and includes some my preferences(e.g. vmmUserPool patch).
```nix
# package.nix
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  callPackage,
  cloud-hypervisor,
  cmake,
  libseccomp,
  lvm2,
  openssl,
  pkg-config,
  protobuf,
  zlib,
  OVMF,
  qemu_kvm,
  shadow,
  virtiofsd,
  withDragonball ? true,
  # Rootless hypervisors normally get a throwaway user from useradd per
  # sandbox. Set e.g. { prefix = "kata-vmm-"; size = 32; } to take one of
  # the pre-provisioned users <prefix>0..<size-1> instead, for hosts where
  # /etc/passwd cannot be modified at runtime (NixOS with mutableUsers = false).
  vmmUserPool ? null,
}:

let
  images = callPackage ./images.nix { inherit (finalAttrs) version; };
  finalAttrs = {
    version = "4.2.0";
  };

  makeFlags = [
    "PREFIX=${placeholder "out"}"
    "QEMUBINDIR=${qemu_kvm}/bin"
    "CLHBINDIR=${lib.getBin cloud-hypervisor}/bin"
    "PKGDATADIR=${images}/share/kata-containers"
    "DEFVIRTIOFSDAEMON=${virtiofsd}/bin/virtiofsd"
    # Upstream leaves it unset on aarch64, which drops the clh configuration
    "CLHCMD=cloud-hypervisor"
  ]
  # Upstream sets the aarch64 UEFI image for every hypervisor, but clh and
  # dragonball refuse a firmware next to a kernel; it is added back for qemu below.
  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
    "FIRMWAREPATH="
    # Dragonball only builds MMIO devices into the aarch64 FDT, the PCI root
    # disk never shows up (kata-containers/kata-containers#13768).
    # Drop once kata-containers/kata-containers#13769 is released
    "VMROOTFSDRIVER_DB=virtio-blk-mmio"
    "DEFBLOCKSTORAGEDRIVER_DB=virtio-blk-mmio"
  ]
  ++ lib.optional (!withDragonball) "USE_BUILTIN_DB=false";
in
rustPlatform.buildRustPackage {
  pname = "kata-runtime-rs";
  inherit (finalAttrs) version;

  src = fetchFromGitHub {
    owner = "kata-containers";
    repo = "kata-containers";
    tag = finalAttrs.version;
    hash = "sha256-afEm5lcXD4qC2Ezhx7wyZXD5pj4uLPoSnJrvFJL+7qU=";
  };

  cargoHash = "sha256-wbMkdNZwvqjey33//iLUG7cVeO+iEexsDVmIW4gvV0o=";

  patches = [ ./vmm-user-pool.patch ];

  nativeBuildInputs = [
    cmake
    pkg-config
    protobuf
    rustPlatform.bindgenHook
  ];
  buildInputs = [
    libseccomp
    lvm2
    openssl
    zlib
  ];

  dontUseCmakeConfigure = true;

  postPatch = ''
    substituteInPlace src/runtime-rs/crates/hypervisor/src/utils.rs \
      --replace-fail '&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"]' '&["${shadow}/bin/useradd"]' \
      --replace-fail '&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"]' '&["${shadow}/bin/userdel"]' \
      --replace-fail '&["/usr/sbin/nologin", "/sbin/nologin", "/bin/nologin"]' '&["${shadow}/bin/nologin"]'
  '';

  env = {
    OPENSSL_NO_VENDOR = 1;
  }
  // lib.optionalAttrs (vmmUserPool != null) (
    {
      KATA_VMM_USER_POOL_PREFIX = vmmUserPool.prefix;
      KATA_VMM_USER_POOL_SIZE = toString vmmUserPool.size;
    }
    // lib.optionalAttrs (vmmUserPool ? lockDir) {
      KATA_VMM_USER_POOL_LOCK_DIR = vmmUserPool.lockDir;
    }
  );

  preBuild = ''
    make -C src/runtime-rs static-checks-build ${lib.escapeShellArgs makeFlags} \
      KERNELVERITYPARAMS="$(cat ${images}/share/kata-containers/root_hash_base.txt)"
  '';

  cargoBuildFlags = [
    "-p"
    "runtime-rs"
  ];
  buildFeatures = lib.optional withDragonball "dragonball";

  doCheck = false;

  postInstall = ''
    make -C src/runtime-rs install-configs ${lib.escapeShellArgs makeFlags} DESTDIR=/
  ''
  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
    sed -i 's#^firmware = ""#firmware = "${OVMF.fd}/FV/AAVMF_CODE.fd"#' \
      $out/share/defaults/kata-containers/runtime-rs/configuration-qemu*.toml
  '';

  passthru = {
    inherit images;
    configDir = "share/defaults/kata-containers/runtime-rs";
  };

  meta = {
    description = "Kata Containers Rust runtime (containerd-shim-kata-v2)";
    homepage = "https://github.com/kata-containers/kata-containers";
    changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${finalAttrs.version}";
    license = lib.licenses.asl20;
    mainProgram = "containerd-shim-kata-v2";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
```
```nix
# image.nix
{
  lib,
  stdenvNoCC,
  fetchurl,
  zstd,
  version,
}:

let
  arch =
    {
      x86_64-linux = "amd64";
      aarch64-linux = "arm64";
    }
    .${stdenvNoCC.hostPlatform.system}
      or (throw "kata-runtime-rs: unsupported system ${stdenvNoCC.hostPlatform.system}");
in
stdenvNoCC.mkDerivation {
  pname = "kata-images-rs";
  inherit version;

  src = fetchurl {
    url = "https://github.com/kata-containers/kata-containers/releases/download/${version}/kata-static-${version}-${arch}.tar.zst";
    hash =
      {
        amd64 = "sha256-uCiQT6Px5J3dfceZxyyxUDzR53LTVMOYfI1BibKmI6g=";
        arm64 = "sha256-XdTp8tXqnmvfovR2szFTNbWCUjZvzaJ3WjCU/I/sN2s=";
      }
      .${arch};
  };

  nativeBuildInputs = [ zstd ];

  # The full payload is ~1 GiB; only the default kernel, the dragonball kernel,
  # the base image and its dm-verity parameters are kept.
  unpackPhase = ''
    runHook preUnpack
    tar --zstd -xf $src --wildcards \
      './opt/kata/share/kata-containers/vmlinux*' \
      './opt/kata/share/kata-containers/kata-containers.img' \
      './opt/kata/share/kata-containers/kata-ubuntu-*.image' \
      './opt/kata/share/kata-containers/root_hash_base.txt'
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    d=opt/kata/share/kata-containers
    install -Dm444 -t $out/share/kata-containers $d/root_hash_base.txt
    for f in vmlinux.container vmlinux-dragonball-experimental.container kata-containers.img; do
      cp -L $d/$f $out/share/kata-containers/$f
    done
    runHook postInstall
  '';

  meta = {
    description = "Kata Containers guest kernels and rootfs image";
    homepage = "https://github.com/kata-containers/kata-containers";
    license = lib.licenses.asl20;
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
```
```patch
--- a/src/runtime-rs/crates/hypervisor/src/utils.rs
+++ b/src/runtime-rs/crates/hypervisor/src/utils.rs
@@ -9,7 +9,7 @@
     fs::{metadata, set_permissions, File, OpenOptions, Permissions},
     io,
     os::{
-        fd::{BorrowedFd, RawFd},
+        fd::{AsRawFd, BorrowedFd, RawFd},
         unix::fs::{MetadataExt, PermissionsExt},
     },
     path::{Path, PathBuf},
@@ -288,7 +288,72 @@
     remove_dir_all_if_exists(vmm_user_runtime_dir(uid))
 }

+// Build-time opt-in to pick VMM users from a pre-provisioned pool instead of
+// running useradd/userdel, for hosts whose /etc/passwd is not writable at
+// runtime (e.g. NixOS with immutable users).
+const VMM_USER_POOL_PREFIX: Option<&str> = option_env!("KATA_VMM_USER_POOL_PREFIX");
+const VMM_USER_POOL_SIZE: Option<&str> = option_env!("KATA_VMM_USER_POOL_SIZE");
+const VMM_USER_POOL_LOCK_DIR: Option<&str> = option_env!("KATA_VMM_USER_POOL_LOCK_DIR");
+
+lazy_static! {
+    // Held until the shim, which serves a single sandbox, exits.
+    static ref VMM_USER_POOL_LOCK: std::sync::Mutex<Option<File>> = std::sync::Mutex::new(None);
+}
+
+fn create_vmm_user_from_pool(prefix: &str) -> Result<String> {
+    let size: u32 = VMM_USER_POOL_SIZE
+        .unwrap_or("0")
+        .parse()
+        .context("invalid KATA_VMM_USER_POOL_SIZE")?;
+    let lock_dir = Path::new(VMM_USER_POOL_LOCK_DIR.unwrap_or("/run/kata-vmm-users"));
+    std::fs::create_dir_all(lock_dir)?;
+    set_permissions(lock_dir, Permissions::from_mode(0o700))?;
+
+    for i in 0..size {
+        let name = format!("{}{}", prefix, i);
+        let file = OpenOptions::new()
+            .create(true)
+            .truncate(false)
+            .write(true)
+            .open(lock_dir.join(&name))?;
+        // SAFETY: the fd stays valid for the lifetime of `file`.
+        if unsafe { libc::flock(file.as_raw_fd(), libc::LOCK_EX | libc::LOCK_NB) } != 0 {
+            continue;
+        }
+        let uid = nix::unistd::User::from_name(&name)?
+            .ok_or_else(|| anyhow!("pool user {} does not exist", name))?
+            .uid
+            .as_raw();
+        // A VMM left behind by a crashed shim may still run as this user.
+        if uid_in_use(uid)? {
+            continue;
+        }
+        *VMM_USER_POOL_LOCK.lock().unwrap() = Some(file);
+        return Ok(name);
+    }
+    Err(anyhow!("all {} pooled VMM users are in use", size))
+}
+
+fn uid_in_use(uid: u32) -> Result<bool> {
+    for entry in std::fs::read_dir("/proc")? {
+        let entry = entry?;
+        if !entry.file_name().to_string_lossy().bytes().all(|b| b.is_ascii_digit()) {
+            continue;
+        }
+        if let Ok(m) = metadata(entry.path()) {
+            if m.uid() == uid {
+                return Ok(true);
+            }
+        }
+    }
+    Ok(false)
+}
+
 pub fn create_vmm_user() -> Result<String> {
+    if let Some(prefix) = VMM_USER_POOL_PREFIX {
+        return create_vmm_user_from_pool(prefix);
+    }
+
     let useradd_path =
         first_valid_executable_path(&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"])?;
     let nologin_path =
@@ -313,6 +378,11 @@
 }

 pub fn remove_vmm_user(user: &str) -> Result<()> {
+    if VMM_USER_POOL_PREFIX.is_some() {
+        VMM_USER_POOL_LOCK.lock().unwrap().take();
+        return Ok(());
+    }
+
     let userdel_path =
         first_valid_executable_path(&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"])?;
```
