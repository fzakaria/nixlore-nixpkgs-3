From: "Andrew DeVries" <andrew@andrewdevries.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p2poolv2: init at 0.19.1
Date: Wed, 11 Nov 2026 18:33:20 +0000
Message-ID: <586845.patch.a3f6e7041084@nixpkgs.nixlore.dev>
In-Reply-To: <586845@nixpkgs.nixlore.dev>
References: <586845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586845/commits/a3f6e70410847ee92aaf26bd1e8ecda8fe98e1f0
X-GitHub-Login: adevries17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p2/p2poolv2/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/p2/p2poolv2/package.nix

diff --git a/pkgs/by-name/p2/p2poolv2/package.nix b/pkgs/by-name/p2/p2poolv2/package.nix
new file mode 100644
index 000000000000..6d9d1a4de2b3
--- /dev/null
+++ b/pkgs/by-name/p2/p2poolv2/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  aws-lc,
+  cacert,
+  makeWrapper,
+  openssl,
+  pkg-config,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "p2poolv2";
+  version = "0.19.1";
+  useNextest = true;
+
+  src = fetchFromGitHub {
+    owner = "p2poolv2";
+    repo = "p2poolv2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rqiKbAIYHFc7kB4B+AKoIdnjCpBbqgYdOJTpBUeWjVI=";
+  };
+
+  cargoHash = "sha256-1nFJRIimM5N6aKIRJ3zxOWlb/1zDhOgnGb6sxUaCwkY=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+    openssl
+    cacert
+    makeWrapper
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  postInstall = ''
+    # copy static api files
+    mkdir -p $out/share/p2poolv2
+    cp -r p2poolv2_api/static $out/share/p2poolv2/static
+    # --set-default: a user-supplied P2POOL_STATIC_DIR still wins
+    wrapProgram $out/bin/p2poolv2 --set-default P2POOL_STATIC_DIR $out/share/p2poolv2/static
+  '';
+
+  meta = {
+    description = "Peer-to-peer Bitcoin mining pool where miners coordinate directly and verify their rewards without centralized operators";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+
+    maintainers = with lib.maintainers; [
+      adevries17
+      msgilligan
+    ];
+    mainProgram = "p2poolv2";
+  };
+})
