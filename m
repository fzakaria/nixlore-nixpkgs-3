From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: remove
Date: Mon, 30 Nov 2026 10:21:02 +0000
Message-ID: <595497.patch.2dcb5e0b0549@nixpkgs.nixlore.dev>
In-Reply-To: <595497@nixpkgs.nixlore.dev>
References: <595497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595497/commits/2dcb5e0b0549cc8857df2214f3dfa80370c10c63
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |   2 +-
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/programs/clash-verge.nix        | 129 ------------------
 nixos/modules/rename.nix                      |   4 +
 pkgs/by-name/cl/clash-verge-rev/package.nix   |  99 --------------
 .../patch-service-directory.patch             |  65 ---------
 pkgs/by-name/cl/clash-verge-rev/service.nix   |  45 ------
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 113 ---------------
 .../cl/clash-verge-rev/update-webpki.patch    | 103 --------------
 pkgs/top-level/aliases.nix                    |   1 +
 11 files changed, 8 insertions(+), 556 deletions(-)
 delete mode 100644 nixos/modules/programs/clash-verge.nix
 delete mode 100644 pkgs/by-name/cl/clash-verge-rev/package.nix
 delete mode 100644 pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
 delete mode 100644 pkgs/by-name/cl/clash-verge-rev/service.nix
 delete mode 100644 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
 delete mode 100644 pkgs/by-name/cl/clash-verge-rev/update-webpki.patch

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 0a7b223f59a3..9b37ad3ee673 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -63,7 +63,7 @@ In addition to numerous new and updated packages, this release has the following
 
 - [Budgie Desktop](https://github.com/BuddiesOfBudgie/budgie-desktop), a familiar, modern desktop environment. Available as `services.xserver.desktopManager.budgie`.
 
-- [clash-verge](https://github.com/zzzgydi/clash-verge), a Clash GUI based on tauri. Available as [programs.clash-verge](#opt-programs.clash-verge.enable).
+- [clash-verge](https://github.com/zzzgydi/clash-verge), a Clash GUI based on tauri. Available as `programs.clash-verge`.
 
 - [Cloudlog](https://www.magicbug.co.uk/cloudlog/), a web-based Amateur Radio logging application. Available as [services.cloudlog](#opt-services.cloudlog.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..4e45c32799ac 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -40,6 +40,8 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `programs.clash-verge` has been removed because the `clash-verge-rev` package was unmaintained and thus dropped from nixpkgs.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..bb8007ce5847 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -195,7 +195,6 @@
   ./programs/cfs-zen-tweaks.nix
   ./programs/chromium.nix
   ./programs/chrysalis.nix
-  ./programs/clash-verge.nix
   ./programs/cloudfoundry-cli.nix
   ./programs/cnping.nix
   ./programs/comma.nix
diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
deleted file mode 100644
index 511599efc9ac..000000000000
--- a/nixos/modules/programs/clash-verge.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  imports = [
-  ];
-  options.programs.clash-verge = {
-    enable = lib.mkEnableOption "Clash Verge";
-    package = lib.mkOption {
-      type = lib.types.package;
-      description = ''
-        The clash-verge package to use. Available options are
-        clash-verge-rev and clash-nyanpasu, both are forks of
-        the original clash-verge project.
-      '';
-      default = pkgs.clash-verge-rev;
-      defaultText = lib.literalExpression "pkgs.clash-verge-rev";
-    };
-    serviceMode = lib.mkEnableOption "Service Mode";
-    tunMode = lib.mkEnableOption "" // {
-      description = ''
-        Whether to set the capabilities required for TUN mode.
-
-        Without these capabilities, Clash Verge's DNS settings will not work in TUN mode.
-
-        When enabled, reverse path filtering will be set to loose instead of strict.
-      '';
-    };
-    autoStart = lib.mkEnableOption "Clash Verge auto launch";
-    group = lib.mkOption {
-      type = lib.types.str;
-      example = "wheel";
-      default = "users";
-      description = ''
-        The group to grant access to clash-verge-rev's service socket.
-
-        For better security, you should set a group that only contains
-        users who need to access clash-verge-rev's service socket.
-      '';
-    };
-  };
-
-  config =
-    let
-      cfg = config.programs.clash-verge;
-    in
-    lib.mkIf cfg.enable {
-
-      environment.systemPackages = [
-        cfg.package
-        (lib.mkIf cfg.autoStart (
-          pkgs.makeAutostartItem {
-            name = "clash-verge";
-            package = cfg.package;
-          }
-        ))
-      ];
-
-      security.wrappers.clash-verge = lib.mkIf cfg.tunMode {
-        owner = "root";
-        group = "root";
-        capabilities = "cap_net_bind_service,cap_net_raw,cap_net_admin=+ep";
-        source = "${lib.getExe cfg.package}";
-      };
-
-      assertions = [
-        {
-          assertion =
-            cfg.tunMode
-            ->
-              config.networking.firewall.checkReversePath != true
-              && config.networking.firewall.checkReversePath != "strict";
-          message = ''
-            {option}`programs.clash-verge.tunMode` requires {option}`networking.firewall.checkReversePath`
-            to be set to `false` or `"loose"`.
-          '';
-        }
-      ];
-
-      networking.firewall.checkReversePath = lib.mkIf cfg.tunMode (lib.mkDefault "loose");
-
-      systemd.services.clash-verge = lib.mkIf cfg.serviceMode {
-        enable = true;
-        description = "Clash Verge Service Mode";
-        serviceConfig = {
-          ExecStart = "${cfg.package}/bin/clash-verge-service";
-          Restart = "on-failure";
-          Group = cfg.group;
-          ProtectSystem = "strict";
-          NoNewPrivileges = true;
-          ProtectHostname = true;
-          ProtectProc = "invisible";
-          ProcSubset = "pid";
-          SystemCallArchitectures = "native";
-          PrivateTmp = true;
-          PrivateMounts = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          LockPersonality = true;
-          RestrictRealtime = true;
-          RuntimeDirectory = "clash-verge-rev";
-          StateDirectory = "clash-verge-service";
-          ProtectClock = true;
-          MemoryDenyWriteExecute = true;
-          RestrictSUIDSGID = true;
-          RestrictNamespaces = [ "~user cgroup mnt uts" ];
-          RestrictAddressFamilies = [
-            "AF_INET AF_INET6 AF_NETLINK AF_PACKET AF_UNIX"
-          ];
-          CapabilityBoundingSet = [
-            "CAP_NET_ADMIN CAP_NET_RAW CAP_SYS_ADMIN CAP_DAC_OVERRIDE CAP_SETUID CAP_SETGID CAP_CHOWN CAP_MKNOD"
-          ];
-          SystemCallFilter = [
-            "~@aio @chown @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @pkey @privileged @raw-io @reboot @sandbox @setuid @swap @timer"
-          ];
-          SystemCallErrorNumber = "EPERM";
-        };
-        wantedBy = [ "multi-user.target" ];
-      };
-    };
-
-  meta.maintainers = pkgs.clash-verge-rev.meta.maintainers;
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 4674a42dcc04..6df244f5c00d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -78,6 +78,10 @@ in
       "programs"
       "cardboard"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [
+      "programs"
+      "clash-verge"
+    ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [
       "programs"
       "ecryptfs"
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
deleted file mode 100644
index 9878f4a1f8dc..000000000000
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  mihomo,
-  callPackage,
-  fetchFromGitHub,
-  dbip-country-lite,
-  stdenv,
-  wrapGAppsHook3,
-  v2ray-geoip,
-  v2ray-domain-list-community,
-  libsoup_3,
-}:
-let
-  pname = "clash-verge-rev";
-  # Please keep service version in sync
-  version = "2.5.2";
-
-  src = fetchFromGitHub {
-    owner = "clash-verge-rev";
-    repo = "clash-verge-rev";
-    tag = "v${version}";
-    hash = "sha256-5Txjuzq91D+FfBHaXenES4eprIdIKHUFMOKtrHSdbw4=";
-  };
-
-  cargoPatches = [
-    # TODO: remove once upstream updates webpki
-    #  rustls-webpki 0.103.15 -> 0.103.16
-    #  webpki-root 1.0.9 -> 1.0.10
-    ./update-webpki.patch
-  ];
-
-  pnpm-hash = "sha256-AS07hD3QqPJDLLUvNgArtXpH54ek14PmEjevP1WxTHs=";
-  vendor-hash = "sha256-SrBrMcAJ9bboFytioXXSQmKYytyHo7qOl98NmsEn7VA=";
-
-  service = callPackage ./service.nix {
-    inherit
-      meta
-      ;
-  };
-
-  unwrapped = callPackage ./unwrapped.nix {
-    inherit
-      pname
-      version
-      src
-      cargoPatches
-      pnpm-hash
-      vendor-hash
-      meta
-      libsoup_3
-      ;
-  };
-
-  meta = {
-    description = "Clash GUI based on tauri";
-    homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
-    longDescription = ''
-      Clash GUI based on tauri
-      Setting NixOS option `programs.clash-verge.enable = true` is recommended.
-    '';
-    license = lib.licenses.gpl3Only;
-    mainProgram = "clash-verge";
-    maintainers = with lib.maintainers; [
-      hhr2020
-    ];
-    platforms = lib.platforms.linux;
-  };
-in
-stdenv.mkDerivation {
-  inherit
-    pname
-    src
-    version
-    meta
-    ;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,share,lib/Clash\ Verge/resources}
-    cp -r ${unwrapped}/share/* $out/share
-    cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
-    # This can't be symbol linked. It will find mihomo in its runtime path
-    cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
-    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
-    # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
-    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
-    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
-    ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
-
-    runHook postInstall
-  '';
-  # For testing convenience
-  passthru = { inherit unwrapped service; };
-}
diff --git a/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch b/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
deleted file mode 100644
index 8b9aa2962a23..000000000000
--- a/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-diff --git a/src/core/server.rs b/src/core/server.rs
-index 0098b20..db189e2 100644
---- a/src/core/server.rs
-+++ b/src/core/server.rs
-@@ -73,7 +73,7 @@ pub async fn run_ipc_server() -> Result<JoinHandle<Result<()>>> {
-                 tokio::time::sleep(std::time::Duration::from_millis(25)).await;
-             }
-             if socket_ready {
--                fs::set_permissions(paths.ipc_path(), Permissions::from_mode(0o777)).await?;
-+                fs::set_permissions(paths.ipc_path(), Permissions::from_mode(0o660)).await?;
-             } else {
-                 warn!(
-                     "IPC socket {:?} did not appear before permission update timeout",
-@@ -298,19 +298,9 @@ fn ensure_ipc_dir(dir: &std::path::Path) -> std::io::Result<()> {
-         return Err(std::io::Error::last_os_error());
-     }
-
--    let gid = resolve_ipc_dir_gid();
--    // 以 root 运行(生产/launchd)时强制属主为 root:若攻击者预置 `/tmp/verge` 为其拥有的
--    // 真实目录,必须夺回属主,否则其以 owner 身份保留对目录(及内部 socket)的管理权。
--    // 非 root(测试/开发)既无权设 root 属主也无攻击面,跳过 chown,仅设权限位。
--    // chown/chmod 失败即 fatal;`&&`/`||` 短路使 `last_os_error()` 为失败 syscall 的 errno。
--    let chown_ok =
--        unsafe { platform_lib::geteuid() } != 0 || unsafe { platform_lib::fchown(fd, 0, gid) } == 0;
--    let ok = chown_ok && unsafe { platform_lib::fchmod(fd, 0o2770 as platform_lib::mode_t) } == 0;
--    let result = if ok {
--        Ok(())
--    } else {
--        Err(std::io::Error::last_os_error())
--    };
-+    // The NixOS module's RuntimeDirectory owns the directory access policy.
-+    // Opening it with O_NOFOLLOW above still validates that it is not a symlink.
-+    let result: std::io::Result<()> = Ok(());
-     unsafe {
-         platform_lib::close(fd);
-     }
-@@ -414,14 +404,9 @@ pub fn spawn_socket_dir_watchdog() {
-                 continue;
-             }
-
--            // 目录已存在：组属可能过期(开机落 staff、之后控制台用户主组不同)，或被替换为
--            // symlink/文件。用 lstat(no-follow)判断，必要时经 ensure_ipc_dir 安全收敛
--            // (issue #7333 开机竞态尾部 + /tmp symlink 防护)。一致则跳过，避免抖动。
--            use std::os::unix::fs::MetadataExt;
--            let needs_fix = match std::fs::symlink_metadata(dir) {
--                Ok(meta) if meta.file_type().is_dir() => meta.gid() != resolve_ipc_dir_gid(),
--                _ => true,
--            };
-+            // RuntimeDirectory owns group and mode; only reject a replaced path.
-+            let needs_fix =
-+                !matches!(std::fs::symlink_metadata(dir), Ok(meta) if meta.file_type().is_dir());
-             if needs_fix && let Err(e) = ensure_ipc_dir(dir) {
-                 warn!("Failed to re-apply ownership on {:?}: {}", dir, e);
-             }
-diff --git a/src/lib.rs b/src/lib.rs
-index a21f89b..81175fc 100644
---- a/src/lib.rs
-+++ b/src/lib.rs
-@@ -24,6 +24,6 @@ pub use client::*;
-
- #[cfg(all(unix, not(feature = "test")))]
--pub static IPC_PATH: &str = "/tmp/verge/clash-verge-service.sock";
-+pub static IPC_PATH: &str = "/run/clash-verge-rev/service.sock";
- #[cfg(all(windows, not(feature = "test")))]
- pub static IPC_PATH: &str = r"\\.\pipe\clash-verge-service";
diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
deleted file mode 100644
index bd9c3b776f67..000000000000
--- a/pkgs/by-name/cl/clash-verge-rev/service.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  rustPlatform,
-  fetchFromGitHub,
-  meta,
-  procps,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "clash-verge-service-ipc";
-  version = "2.3.3";
-
-  src = fetchFromGitHub {
-    owner = "clash-verge-rev";
-    repo = "clash-verge-service-ipc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/kr0C+4bhal7DqKudtZvhPYUyn6xbxQw57g6ieJV64w=";
-  };
-
-  patches = [
-    # Let the NixOS module's RuntimeDirectory/Group own socket access policy.
-    # Upstream defaults target installer-managed /tmp paths and broad fallback
-    # permissions, which do not fit the hardened systemd service.
-    ./patch-service-directory.patch
-  ];
-
-  cargoHash = "sha256-2/lFfhP2414iiH+zG2TvNy6uaCzDldoo7sIfhKrQaFg=";
-
-  buildFeatures = [
-    "standalone"
-  ];
-
-  nativeCheckInputs = [
-    procps
-  ];
-  # build test helper binaries for tests
-  preCheck = ''
-    cargo build --features=standalone,test
-  '';
-  checkFeatures = [
-    "standalone"
-    "test"
-    "client"
-  ];
-  inherit meta;
-})
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
deleted file mode 100644
index 6959e7394111..000000000000
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  pname,
-  version,
-  src,
-  cargoPatches,
-  meta,
-
-  pnpm-hash,
-  vendor-hash,
-
-  rustPlatform,
-  cargo-tauri,
-  jq,
-  moreutils,
-  nodejs,
-  pkg-config,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-
-  aws-lc,
-  glib,
-  kdePackages,
-  libayatana-appindicator,
-  libsForQt5,
-  libsoup_3,
-  openssl,
-  webkitgtk_4_1,
-}:
-rustPlatform.buildRustPackage {
-  inherit
-    version
-    src
-    meta
-    cargoPatches
-    ;
-  pname = "${pname}-unwrapped";
-
-  cargoHash = vendor-hash;
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit
-      pname
-      version
-      src
-      ;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = pnpm-hash;
-  };
-
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  };
-
-  postPatch = ''
-    # We disable the option to try to use the bleeding-edge version of mihomo
-    # If you need a newer version, you can override the mihomo input of the wrapped package
-    sed -i -e '/Mihomo Alpha/d' ./src/components/setting/mods/clash-core-viewer.tsx
-
-    # Set service.sock path
-    substituteInPlace $cargoDepsCopy/*/clash_verge_service_ipc-*/src/lib.rs \
-      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock"
-    # Set verge-mihomo.sock path
-    substituteInPlace src-tauri/src/utils/dirs.rs \
-      --replace-fail 'once("/tmp")' 'once(&std::env::var("XDG_RUNTIME_DIR").unwrap_or_else(|_| std::env::var("UID").map(|uid| format!("/run/user/{}", uid)).unwrap_or_else(|_| "/tmp".to_string())))' \
-      --replace-fail 'join("verge")' 'join("clash-verge-rev")'
-
-    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
-      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-
-    substituteInPlace $cargoDepsCopy/*/sysproxy-*/src/linux.rs \
-      --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"' \
-      --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
-      --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'
-
-    # this file tries to override the linker used when compiling for certain platforms
-    rm .cargo/config.toml
-
-    # disable updater and don't try to bundle helper binaries
-    jq '
-      .bundle.createUpdaterArtifacts = false |
-      del(.bundle.resources) |
-      del(.bundle.externalBin)
-    ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
-
-    jq 'del(.bundle.externalBin)' src-tauri/tauri.linux.conf.json | sponge src-tauri/tauri.linux.conf.json
-  '';
-
-  nativeBuildInputs = [
-    cargo-tauri.hook
-    jq
-    moreutils
-    nodejs
-    pkg-config
-    pnpmConfigHook
-    pnpm_11
-  ];
-
-  buildInputs = [
-    aws-lc
-    libayatana-appindicator
-    libsoup_3
-    openssl
-    webkitgtk_4_1
-  ];
-
-  # make sure the .desktop file name does not contain whitespace,
-  # so that the service can register it as an auto-start item
-  postInstall = ''
-    mv $out/share/applications/Clash\ Verge.desktop $out/share/applications/clash-verge.desktop
-  '';
-}
diff --git a/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch b/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
deleted file mode 100644
index 6b003fbb3673..000000000000
--- a/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
+++ /dev/null
@@ -1,103 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 4b817ca..5d73d46 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -382,9 +382,9 @@ checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
- 
- [[package]]
- name = "aws-lc-rs"
--version = "1.17.1"
-+version = "1.18.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4342d8937fc7e5dd9b1c60292261c0670c882a2cd1719cfc11b1af41731e32ad"
-+checksum = "faac5829c2b74c28f830747e7818ccfb684261b5f48a1118b1e2a13d36dfab13"
- dependencies = [
-  "aws-lc-sys",
-  "zeroize",
-@@ -392,9 +392,9 @@ dependencies = [
- 
- [[package]]
- name = "aws-lc-sys"
--version = "0.42.0"
-+version = "0.46.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6d9ceb1da931507a12f4fccea479dccd00da1943e1b4ae72d8e502d707361444"
-+checksum = "f1622d8446a2d4b2ce0c7eefc73dd43a99779028d5ee5c2dd8073a658ba8a2bc"
- dependencies = [
-  "cc",
-  "cmake",
-@@ -2259,7 +2259,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
- dependencies = [
-  "libc",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -5987,7 +5987,7 @@ dependencies = [
-  "errno",
-  "libc",
-  "linux-raw-sys 0.12.1",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -6046,7 +6046,7 @@ dependencies = [
-  "security-framework",
-  "security-framework-sys",
-  "webpki-root-certs",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -6057,9 +6057,9 @@ checksum = "f87165f0995f63a9fbeea62b64d10b4d9d8e78ec6d7d51fb2125fda7bb36788f"
- 
- [[package]]
- name = "rustls-webpki"
--version = "0.103.13"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "61c429a8649f110dddef65e2a5ad240f747e85f7758a6bccc7e5777bd33f756e"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "aws-lc-rs",
-  "ring",
-@@ -7551,10 +7551,10 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
- dependencies = [
-  "fastrand",
-- "getrandom 0.3.4",
-+ "getrandom 0.4.3",
-  "once_cell",
-  "rustix 1.1.4",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -8852,18 +8852,18 @@ dependencies = [
- 
- [[package]]
- name = "webpki-root-certs"
--version = "1.0.8"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "0d46a5a140e6f7afeccd8eae97eff335163939eac8b929834875168b29b3d267"
-+checksum = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
- dependencies = [
-  "rustls-pki-types",
- ]
- 
- [[package]]
- name = "webpki-roots"
--version = "1.0.8"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "bf85cb06032201fa7c6f829d7db5a7e5aa45bcc0655327713065f6f0576731bf"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5027d4fb4935..f1c878035181 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -604,6 +604,7 @@ mapAliases {
   clang_16 = throw "clang_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clang_17 = throw "clang_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clang_18 = throw "clang_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
+  clash-verge-rev = throw "'clash-verge-rev' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-12-17
   clashmi = throw "'clashmi' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
   clasp = throw "'clasp' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   classads = throw "'classads' has been removed, as it is unmaintained both upstream and in nixpkgs"; # Added 2026-06-27
