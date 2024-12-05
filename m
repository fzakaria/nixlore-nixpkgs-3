From: "terrorbyte" <1601039+terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcp: init at 0.10.0
Date: Thu, 05 Dec 2024 00:56:45 +0000
Message-ID: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923/commits/1cc0193e74a402ae976bfd4b69824c18ef10d7cd
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcp/package.nix | 92 +++++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcp/package.nix

diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
new file mode 100644
index 000000000000..82eabb2d3109
--- /dev/null
+++ b/pkgs/by-name/qc/qcp/package.nix
@@ -0,0 +1,92 @@
+{
+  aws-lc,
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qcp";
+  version = "0.10.0";
+
+  # Tags required to fix the binary version
+  GITHUB_REF_TYPE = "tag";
+  GITHUB_REF_NAME = finalAttrs.version;
+
+  src = fetchFromGitHub {
+    owner = "crazyscot";
+    repo = "qcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MoXS97ekPVCr+pVsu7X6gdb8uD9S5Fjz9vwCILGd/48=";
+  };
+
+  cargoHash = "sha256-ix/a8+54qUf37wVxTax0FWrx9zuGNWg8HVa/bN5dMgk=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  postInstall = ''
+    installManPage $src/qcp/misc/generated/qcp.1 $src/qcp/misc/generated/qcp_config.5
+    install -Dm644 $src/qcp/misc/20-qcp.conf $out/etc/sysctl.d/20-qcp.conf
+    install -Dm644 $src/qcp/misc/qcp.conf $out/etc/qcp.conf
+  '';
+
+  checkFlags = [
+    # SSH home directory tests will not work in nix sandbox
+    "--skip=config::ssh::includes::test::home_dir"
+    "--skip=control::process::test::ssh_no_such_host"
+    # Attempts to reach outside of the nix sandbox
+    "--skip=os::unix::test::config_paths"
+    # Permission checks in the sandbox appear to always fail
+    "--skip=session::get::test::permission_denied"
+    # Multiple network tests will fail in sanbox
+    "--skip=client::main_loop::test::endpoint_create_close"
+    "--skip=util::dns::tests::ipv4"
+    "--skip=util::dns::tests::ipv6"
+    # Tracing attempts to access stdout and angers the sandbox
+    "--skip=util::tracing::test::test_create_layers_with_invalid_level"
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    # Skip unix tests on darwin
+    "--skip=control::channel::test::happy_path"
+    "--skip=os::unix::test::test_buffers_gigantic_err"
+    "--skip=os::unix::test::test_buffers_small_ok"
+    "--skip=os::windows::test::test_buffers_gigantic_err"
+    "--skip=os::windows::test::test_buffers_small_ok"
+    "--skip=session::put::test::write_fail_dest_dir_missing"
+    "--skip=session::put::test::write_fail_io_error"
+    "--skip=session::put::test::write_fail_permissions"
+    "--skip=util::socket::test::bind_ipv6"
+    "--skip=util::socket::test::bind_range"
+    "--skip=util::socket::test::set_socket_bufsize_direct"
+    "--skip=util::socket::test::set_udp_buffer_sizes_large_fails"
+    "--skip=util::socket::test::set_udp_buffer_sizes_small_succeeds"
+  ];
+  checkType = "debug";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Experimental high-performance remote file copy utility for long-distance internet connections";
+    homepage = "https://github.com/crazyscot/qcp";
+    changelog = "https://github.com/crazyscot/qcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "qcp";
+  };
+})
