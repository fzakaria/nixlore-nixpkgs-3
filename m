From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydrascale: init at 1.8.2
Date: Sat, 03 Oct 2026 08:30:39 +0000
Message-ID: <569707.patch.4747d97658bc@nixpkgs.nixlore.dev>
In-Reply-To: <569707@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707/commits/4747d97658bc82342b51e1524dbea51c6214ae73
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (glm-5.3-flash)
---
 pkgs/by-name/hy/hydrascale/package.nix | 98 ++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydrascale/package.nix

diff --git a/pkgs/by-name/hy/hydrascale/package.nix b/pkgs/by-name/hy/hydrascale/package.nix
new file mode 100644
index 000000000000..dfe68528cce0
--- /dev/null
+++ b/pkgs/by-name/hy/hydrascale/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  coreutils,
+  iproute2,
+  iptables,
+  procps,
+  tailscale,
+  versionCheckHook,
+  nix-update-script,
+  nixosTests,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hydrascale";
+  version = "1.8.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Crank-Git";
+    repo = "Hydrascale";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t+8Z/QkcG33GQxA/tpGjkMB3I4RsnIsIRPjgmdwnUcQ=";
+  };
+
+  vendorHash = "sha256-eQHU0tkhWIAqVMp9mAsD8Se53QOGdUA9rbk4QdpvpnQ=";
+
+  env.CGO_ENABLED = "0";
+
+  subPackages = [ "cmd/hydrascale" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  # the daemon shells out to ip, ss, iptables, sysctl, tailscale and tailscaled; suffix so
+  # the system's own tailscale wins when there is one
+  postInstall = ''
+    wrapProgram $out/bin/hydrascale \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          iproute2
+          iptables
+          procps
+          tailscale
+        ]
+      }
+
+    # the unit file that `hydrascale install` writes to /etc/systemd/system
+    install -Dm644 cmd/hydrascale/hydrascale.service -t $out/lib/systemd/system
+    substituteInPlace $out/lib/systemd/system/hydrascale.service \
+      --replace-fail /usr/local/bin/hydrascale $out/bin/hydrascale \
+      --replace-fail /bin/kill ${lib.getExe' coreutils "kill"}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hydrascale \
+      --bash <($out/bin/hydrascale completion bash) \
+      --fish <($out/bin/hydrascale completion fish) \
+      --zsh <($out/bin/hydrascale completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    tests = { inherit (nixosTests) hydrascale; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Run multiple Tailscale tailnets simultaneously on one Linux host";
+    longDescription = ''
+      Hydrascale runs one tailscaled per tailnet, each inside its own network
+      namespace, and reconciles the host toward a declarative YAML config. It
+      handles host routes, per-tailnet MagicDNS, local reachability rules and
+      Headscale control servers.
+    '';
+    homepage = "https://github.com/Crank-Git/Hydrascale";
+    changelog = "https://github.com/Crank-Git/Hydrascale/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hydrascale";
+  };
+})
