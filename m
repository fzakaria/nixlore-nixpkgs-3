From: "qacow37" <daily.cow37@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.cord-nvim: 2.2.7 -> 2.3.29
Date: Sun, 20 Dec 2026 15:19:04 +0000
Message-ID: <605085.patch.021386c90f06@nixpkgs.nixlore.dev>
In-Reply-To: <605085@nixpkgs.nixlore.dev>
References: <605085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605085/commits/021386c90f06a4e55da7e8d01ce84aec41024839
X-GitHub-Login: qacow37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vyfor/cord.nvim/releases/tag/v2.3.29

Added nvimSkipModule for "cord.api.log.file" because it requires an ENV
variable to pass the check.
---
 .../non-generated/cord-nvim/default.nix        | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index d0fc34aa2514..a9e5e0920846 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -7,12 +7,12 @@
   vimUtils,
 }:
 let
-  version = "2.2.7";
+  version = "2.3.29";
   src = fetchFromGitHub {
     owner = "vyfor";
     repo = "cord.nvim";
     tag = "v${version}";
-    hash = "sha256-SONErPOIaRltx51+GCsGtR0FDSWp/36x3lDbYLSMxXM=";
+    hash = "sha256-zQNkfw3YrEvs9JMgC5UnVE09S/bCIRT+R1j4KaAA0Kc=";
   };
   cord-server = rustPlatform.buildRustPackage {
     pname = "cord";
@@ -23,10 +23,10 @@ let
     # The version in .github/server-version.txt differs from the one in Cargo.toml
     postPatch = ''
       substituteInPlace .github/server-version.txt \
-        --replace-fail "2.2.6" "${version}"
+        --replace-fail "2.3.13" "${version}"
     '';
 
-    cargoHash = "sha256-14u3rhpDYNKZ4YLoGp6OPeeXDo3EzGYO3yhE9BkDSC0=";
+    cargoHash = "sha256-f2bYDfWFfOm2H4iy0FS4g3NFW7uTB5/1CE7AQSr5llM=";
 
     # cord depends on nightly features
     env.RUSTC_BOOTSTRAP = 1;
@@ -62,10 +62,18 @@ vimUtils.buildVimPlugin {
     inherit cord-server;
   };
 
+  # The lua file `lua/cord/api/log/file.lua` requires
+  # the ENV `CORD_LOG_FILE` to be set,
+  # without the ENV requiring the file fails.
+  nvimSkipModule = [ "cord.api.log.file" ];
+
   meta = {
     homepage = "https://github.com/vyfor/cord.nvim";
     license = lib.licenses.asl20;
     changelog = "https://github.com/vyfor/cord.nvim/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      qacow37
+    ];
   };
 }
