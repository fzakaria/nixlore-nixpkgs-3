From: "qacow37" <daily.cow37@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] vimPlugins.cord-nvim: 2.2.7 -> 2.3.29
Date: Sat, 21 Nov 2026 12:32:12 +0000
Message-ID: <591265.patch.218f15fcc683@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/218f15fcc683cff3945081b541288feab409b625
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123212.FcFw7Jx8tcr54FVpm9uSOJ1VX9IyyU3ZLD1hj8PpBoo@z>

Changelog: https://github.com/vyfor/cord.nvim/releases/tag/v2.3.29

Added nvimSkipModule for "cord.api.log.file" because it requires an ENV
variable to pass the check.
---
 .../vim/plugins/non-generated/cord-nvim/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index d0fc34aa2514..44432116683d 100644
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
@@ -62,6 +62,11 @@ vimUtils.buildVimPlugin {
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
