From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] distant: drop
Date: Mon, 21 Dec 2026 20:56:22 +0000
Message-ID: <605709.patch.076581c0e67c@nixpkgs.nixlore.dev>
In-Reply-To: <605709@nixpkgs.nixlore.dev>
References: <605709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605709/commits/076581c0e67cd0e3bde1beddac8dee64b57007cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221205622.eddE2Cy33rGntbovkj5V5peKXTCr6oxfOl2EGgn5Df8@z>

---
 pkgs/by-name/di/distant/package.nix | 85 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/di/distant/package.nix

diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
deleted file mode 100644
index 6f51d4a6589c..000000000000
--- a/pkgs/by-name/di/distant/package.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  zlib,
-  writableTmpDirAsHomeHook,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "distant";
-  version = "0.20.0";
-
-  src = fetchFromGitHub {
-    owner = "chipsenkbeil";
-    repo = "distant";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
-  };
-
-  # error: linker `aarch64-linux-gnu-gcc` not found
-  postPatch = ''
-    rm .cargo/config.toml
-  '';
-
-  cargoHash = "sha256-HEyPfkusgk8JEYAzIS8Zj5EU0MK4wt4amlsJqBEG/Kc=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zlib
-  ];
-
-  env = {
-    OPENSSL_NO_VENDOR = true;
-  };
-
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
-  checkFlags = [
-    # Requires network access:
-    # failed to lookup address information: Temporary failure in name resolution
-    "--skip=options::common::address::tests::resolve_should_properly_resolve_bind_address"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Timeout on darwin
-    # Custom { kind: TimedOut, error: "" }
-    "--skip=cli::api::watch::should_support_json_reporting_changes_using_correct_request_id"
-    "--skip=cli::api::watch::should_support_json_watching_directory_recursively"
-    "--skip=cli::api::watch::should_support_json_watching_single_file"
-    "--skip=cli::client::fs_watch::should_support_watching_a_directory_recursively"
-    "--skip=cli::client::fs_watch::should_support_watching_a_single_file"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Library and tooling that supports remote filesystem and process operations";
-    homepage = "https://github.com/chipsenkbeil/distant";
-    changelog = "https://github.com/chipsenkbeil/distant/blob/${finalAttrs.version}/CHANGELOG.md";
-    # From the README:
-    # "This project is licensed under either of Apache License, Version 2.0, MIT license at your option."
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    mainProgram = "distant";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 69f6328ad368..cf3299c6cfef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -772,6 +772,7 @@ mapAliases {
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
+  distant = throw "'distant' has been removed as it is no longer maintained"; # Added 2026-12-21
   djmount = throw "'djmount' has been removed as it is no longer maintained"; # Added 2026-05-19
   djvu2pdf = throw "'djvu2pdf' has been removed as it was unmaintained"; # Added 2026-09-20
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
