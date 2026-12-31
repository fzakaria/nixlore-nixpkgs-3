From: "Luvrok" <pawel.2020.navtop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 12:01:22 +0000
Message-ID: <609798.patch.af5dbfa4ddf6@nixpkgs.nixlore.dev>
In-Reply-To: <609798@nixpkgs.nixlore.dev>
References: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798/commits/af5dbfa4ddf6ba22eb72463c819302a1fc21b61e
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/op/opencode-desktop/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 61ee9d2177c9..1971d1598d41 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -221,6 +221,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_LTO = "thin";
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
     ZIG = lib.getExe zig_0_17;
+  }
+  # engine trust pins are read at build time (option_env!) and default to empty
+  # on linux, which leaves the in-app browser/office engines disabled; hashes
+  # are for ENGINE_REVISION 77 and OFFICE_ENGINE_REVISION 15 and need to be
+  # bumped together with them
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) {
+    OPENCODE_BROWSER_ENGINE_TRUST = "sha256:5b11ee81e6b48ebab5eb4523fc44d4fb6b280486321cac536e63bb2bf37ad81d";
+    OPENCODE_BROWSER_CEF_TRUST = "sha256:ee19d19d4f5c6d23def5fd7f10172f4717e8cbbd84196ebdc5eaba1ddf1af5b1";
+    OPENCODE_OFFICE_ENGINE_TRUST = "sha256:114816a21c5b99a537e521e158a3afeb18ca7344408c4c2cba43abd99a9cdc98";
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) {
+    OPENCODE_BROWSER_ENGINE_TRUST = "sha256:806c38a6e43f423a4ceaf14fa1234d3531f75d30955e0e724055f5a849ed4b7c";
+    OPENCODE_BROWSER_CEF_TRUST = "sha256:4e4bdf2fa19e9fc36b9569e9fcd842326b2c6ddf50854e177fd97357423fc9ea";
+    OPENCODE_OFFICE_ENGINE_TRUST = "sha256:a40beae0ea7aa9b3f9e47910f26e92c53649e56882ca2e032e2fa54f2946a36f";
   };
 
   postPatch = ''
