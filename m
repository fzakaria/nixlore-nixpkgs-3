From: "Geraldo Ribeiro" <geraldolsribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] microci: init at 0.60.0
Date: Tue, 22 Dec 2026 14:17:45 +0000
Message-ID: <605992.patch.b6ae74083ded@nixpkgs.nixlore.dev>
In-Reply-To: <605992@nixpkgs.nixlore.dev>
References: <605992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605992/commits/b6ae74083deddc659b0f305612c49233765b2a75
X-GitHub-Login: geraldolsribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141745.L1ZsBbYt6fKR5HZCtI0_vxw_1G4BA5vads8mxlob3kI@z>

---
 pkgs/by-name/mi/microci/package.nix | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/mi/microci/package.nix

diff --git a/pkgs/by-name/mi/microci/package.nix b/pkgs/by-name/mi/microci/package.nix
new file mode 100644
index 000000000000..a56a82bff586
--- /dev/null
+++ b/pkgs/by-name/mi/microci/package.nix
@@ -0,0 +1,80 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gnumake
+, xxd
+, yq-go
+, makeWrapper
+, yaml-cpp
+, openssl
+, zstd
+, zlib
+, cryptopp
+, spdlog
+, fmt
+, jq
+, curl
+, openssh
+, docker
+,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "microci";
+  version = "0.60.0";
+
+  src = fetchFromGitHub {
+    owner = "geraldolsribeiro";
+    repo = "microCI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y6AbneFfmdb9y9mliNOOE81BmZdQBw2/+lH7l9uFX8w=";
+  };
+
+  nativeBuildInputs = [
+    gnumake
+    xxd
+    yq-go
+    makeWrapper
+  ];
+
+  buildInputs = [
+    yaml-cpp
+    openssl
+    zstd
+    zlib
+    cryptopp
+    spdlog
+    fmt
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    make -C src all USE_BIN_COMPRESSION=0 USE_STATIC_LINKING=0
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    bin/microCI --version
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/microCI $out/bin/microCI
+    wrapProgram $out/bin/microCI \
+      --prefix PATH : ${lib.makeBinPath [ jq yq-go curl openssh docker ]}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Generate portable, auditable CI Bash scripts from YAML";
+    homepage = "https://microci.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ geraldolsribeiro ];
+    mainProgram = "microCI";
+    platforms = lib.platforms.linux;
+  };
+})
