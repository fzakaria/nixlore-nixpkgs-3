From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] biomcp: init at 1.0.1
Date: Sun, 27 Dec 2026 17:25:50 +0000
Message-ID: <608138.patch.02e4e5c0f3e5@nixpkgs.nixlore.dev>
In-Reply-To: <608138@nixpkgs.nixlore.dev>
References: <608138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608138/commits/02e4e5c0f3e54354e1dde4aac2225305da170c10
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biomcp/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bi/biomcp/package.nix

diff --git a/pkgs/by-name/bi/biomcp/package.nix b/pkgs/by-name/bi/biomcp/package.nix
new file mode 100644
index 000000000000..d22a50b547df
--- /dev/null
+++ b/pkgs/by-name/bi/biomcp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "biomcp";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "genomoncology";
+    repo = "biomcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8OiEK+Czo4Q8/u+v23TKqUVZ9ctIRa901nGmyFvsYgQ=";
+  };
+
+  # build.rs refuses to build without a full commit hash
+  # We need to set the environment variable to a hash
+  # https://github.com/genomoncology/biomcp/blob/499b7cb9dc2beec56fa7d38ec52066ab4f142cf3/crates/biomcp/build.rs
+  env.BIOMCP_BUILD_REVISION = "499b7cb9dc2beec56fa7d38ec52066ab4f142cf3";
+
+  cargoHash = "sha256-YZ3yNK8Iwdq4cthxh+BAMWv5x8aTRgFTp6aMXbo/b0w=";
+
+  # Otherwise it also builds biodata-convert-example binary
+  cargoBuildFlags = [
+    "--package"
+    "biomcp"
+  ];
+
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
+  meta = {
+    description = "Biomedical MCP server and command line tool for PubMed, ClinicalTrials.gov, ClinVar, openFDA and more";
+    homepage = "https://biomcp.org";
+    license = lib.licenses.mit;
+    mainProgram = "biomcp";
+    maintainers = [ "artur-sannikov" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
