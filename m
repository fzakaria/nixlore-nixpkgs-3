From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshx{,-server}: migrate to by-name
Date: Tue, 26 May 2026 19:34:40 +0000
Message-ID: <524558.patch.02d1c308f7f1@nixpkgs.nixlore.dev>
In-Reply-To: <524558@nixpkgs.nixlore.dev>
References: <524558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524558/commits/02d1c308f7f14768758257334693e09ae1a99319
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshx-server/package.nix | 67 +++++++++++++++++++++++++
 pkgs/by-name/ss/sshx/package.nix        | 40 +++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshx-server/package.nix
 create mode 100644 pkgs/by-name/ss/sshx/package.nix

diff --git a/pkgs/by-name/ss/sshx-server/package.nix b/pkgs/by-name/ss/sshx-server/package.nix
new file mode 100644
index 000000000000..84c169810ac4
--- /dev/null
+++ b/pkgs/by-name/ss/sshx-server/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  buildNpmPackage,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sshx-server";
+  version = "0.4.1";
+
+  cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
+
+  src = fetchFromGitHub {
+    owner = "ekzhang";
+    repo = "sshx";
+    tag = "v${version}";
+    hash = "sha256-+IHV+dJb/j1/tmdqDXo6bqhvj3nBQ7i4AsUeHFA3+NU=";
+  };
+
+  nativeBuildInputs = [ protobuf ];
+
+  cargoBuildFlags = [
+    "--package"
+    "sshx-server"
+  ];
+
+  cargoTestFlags = cargoBuildFlags;
+
+  postPatch = ''
+    substituteInPlace crates/sshx-server/src/web.rs \
+      --replace-fail 'ServeDir::new("build")' 'ServeDir::new("${passthru.web.outPath}")' \
+      --replace-fail 'ServeFile::new("build/spa.html")' 'ServeFile::new("${passthru.web.outPath}/spa.html")'
+  '';
+
+  passthru.web = buildNpmPackage {
+    pname = "sshx-web";
+
+    inherit
+      version
+      src
+      ;
+
+    postPatch = ''
+      substituteInPlace vite.config.ts \
+        --replace-fail 'execSync("git rev-parse --short HEAD").toString().trim()' '"${src.rev}"'
+    '';
+
+    npmDepsHash = "sha256-QdgNtQMjK229QzB5LbCry1hKVPon8IWUnj+v5L7ydfI=";
+
+    installPhase = ''
+      cp -r build $out
+    '';
+  };
+
+  meta = {
+    description = "Fast, collaborative live terminal sharing over the web";
+    homepage = "https://github.com/ekzhang/sshx";
+    changelog = "https://github.com/ekzhang/sshx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pinpox
+    ];
+    mainProgram = "sshx-server";
+  };
+}
diff --git a/pkgs/by-name/ss/sshx/package.nix b/pkgs/by-name/ss/sshx/package.nix
new file mode 100644
index 000000000000..4d60c1a2065e
--- /dev/null
+++ b/pkgs/by-name/ss/sshx/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sshx";
+  version = "0.4.1";
+
+  cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
+
+  src = fetchFromGitHub {
+    owner = "ekzhang";
+    repo = "sshx";
+    tag = "v${version}";
+    hash = "sha256-+IHV+dJb/j1/tmdqDXo6bqhvj3nBQ7i4AsUeHFA3+NU=";
+  };
+
+  nativeBuildInputs = [ protobuf ];
+
+  cargoBuildFlags = [
+    "--package"
+    "sshx"
+  ];
+
+  cargoTestFlags = cargoBuildFlags;
+
+  meta = {
+    description = "Fast, collaborative live terminal sharing over the web";
+    homepage = "https://github.com/ekzhang/sshx";
+    changelog = "https://github.com/ekzhang/sshx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pinpox
+    ];
+    mainProgram = "sshx";
+  };
+}
