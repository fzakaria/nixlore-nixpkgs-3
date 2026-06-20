From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxibooru: init at 0.9.0
Date: Sat, 20 Jun 2026 23:04:40 +0000
Message-ID: <533760.patch.278a3e735804@nixpkgs.nixlore.dev>
In-Reply-To: <533760@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760/commits/278a3e7358045b38855a84cb7d7764e07d5a8545
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/oxibooru/client.nix  | 36 +++++++++++
 pkgs/servers/web-apps/oxibooru/default.nix | 20 ++++++
 pkgs/servers/web-apps/oxibooru/server.nix  | 73 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 4 files changed, 131 insertions(+)
 create mode 100644 pkgs/servers/web-apps/oxibooru/client.nix
 create mode 100644 pkgs/servers/web-apps/oxibooru/default.nix
 create mode 100644 pkgs/servers/web-apps/oxibooru/server.nix

diff --git a/pkgs/servers/web-apps/oxibooru/client.nix b/pkgs/servers/web-apps/oxibooru/client.nix
new file mode 100644
index 000000000000..dd91366910e0
--- /dev/null
+++ b/pkgs/servers/web-apps/oxibooru/client.nix
@@ -0,0 +1,36 @@
+{
+  src,
+  version,
+  lib,
+  buildNpmPackage,
+}:
+
+buildNpmPackage {
+  pname = "oxibooru-client";
+  inherit version;
+
+  src = "${src}/client";
+
+  npmDepsHash = "sha256-Cn45jyRkQPkqc9XgqvTvXT2yOjG8uEag1KGwXJ/7GnQ=";
+  makeCacheWritable = true;
+
+  npmBuildFlags = [
+    "--gzip"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv ./public/* $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Client of Oxibooru, an image board engine based on Szurubooru";
+    homepage = "https://github.com/liamw1/oxibooru";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ratcornu ];
+  };
+}
diff --git a/pkgs/servers/web-apps/oxibooru/default.nix b/pkgs/servers/web-apps/oxibooru/default.nix
new file mode 100644
index 000000000000..6ac5634cc37b
--- /dev/null
+++ b/pkgs/servers/web-apps/oxibooru/default.nix
@@ -0,0 +1,20 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+let
+  version = "0.9.0";
+  src = fetchFromGitHub {
+    owner = "liamw1";
+    repo = "oxibooru";
+    tag = version;
+    hash = "sha256-OO+wAbS7IEtNNA7gorSBSQYPjzbxMfNTxcupnzdglRU=";
+  };
+in
+
+lib.recurseIntoAttrs {
+  client = callPackage ./client.nix { inherit src version; };
+  server = callPackage ./server.nix { inherit src version; };
+}
diff --git a/pkgs/servers/web-apps/oxibooru/server.nix b/pkgs/servers/web-apps/oxibooru/server.nix
new file mode 100644
index 000000000000..e924cc68af20
--- /dev/null
+++ b/pkgs/servers/web-apps/oxibooru/server.nix
@@ -0,0 +1,73 @@
+{
+  src,
+  version,
+  lib,
+  rustPlatform,
+  openssl,
+  perl,
+  pkg-config,
+  tomlq,
+  postgresql,
+  postgresqlTestHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxibooru-server";
+  inherit version;
+
+  src = "${src}/server";
+
+  cargoHash = "sha256-hQ+3iywh0mJVuVRZy+Qn2RWtQlyPK+nTafSQb5CnKig=";
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+    tomlq
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+  ];
+
+  env = {
+    postgresqlEnableTCP = 1;
+    postgresqlTestUserOptions = "SUPERUSER LOGIN PASSWORD 'test'";
+  };
+
+  postPatch = ''
+    echo "POSTGRES_DB=$PGDATABASE" >> .env
+    echo "POSTGRES_USER=$PGUSER" >> .env
+    echo "POSTGRES_PASSWORD=test" >> .env
+  '';
+
+  # Fixes most of the tests
+  dontUseCargoParallelTests = true;
+
+  checkFlags = [
+    # Fails because of the order of the other tests
+    "--skip=api::pool::test::unicode_edge_cases"
+    "--skip=api::pool_category::test::list"
+    "--skip=api::pool_category::test::set_default"
+    "--skip=api::post::test::unicode_edge_cases"
+    "--skip=api::tag::test::blacklist_edge_case"
+    "--skip=api::tag::test::list"
+    "--skip=api::tag::test::unicode_edge_cases"
+    "--skip=api::tag_category::test::blacklist_edge_case"
+    "--skip=api::tag_category::test::list"
+    "--skip=api::tag_category::test::preferences"
+    "--skip=api::tag_category::test::set_default"
+  ];
+
+  meta = {
+    description = "Server of Oxibooru, an image board engine based on Szurubooru";
+    homepage = "https://github.com/liamw1/oxibooru";
+    license = lib.licenses.gpl3;
+    mainProgram = "oxibooru_server";
+    maintainers = with lib.maintainers; [ ratcornu ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..f6fb008c98f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5813,6 +5813,8 @@ with pkgs;
     openssl_4_1
     ;
 
+  oxibooru = callPackage ../servers/web-apps/oxibooru { };
+
   inherit
     (callPackage ../development/libraries/physfs {
     })
