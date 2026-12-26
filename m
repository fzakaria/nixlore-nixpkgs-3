From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stellar-core: fix build with Cargo 1.100
Date: Sat, 26 Dec 2026 05:23:41 +0000
Message-ID: <607523.patch.def2f1b26b32@nixpkgs.nixlore.dev>
In-Reply-To: <607523@nixpkgs.nixlore.dev>
References: <607523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607523/commits/def2f1b26b3207e877fd906408607792159bb991
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/st/stellar-core/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 8967c6e994d3..b9f9ad1821a2 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -213,6 +213,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Due to https://github.com/NixOS/nixpkgs/issues/8567 we cannot rely on
     # having the .git directory present, so directly provide the version
     substituteInPlace src/Makefile.am --replace '$$vers' 'stellar-core ${finalAttrs.version}';
+
+    # Cargo 1.100 moved each Soroban dependency from deps/ to its own output directory.
+    substituteInPlace src/Makefile.am \
+      --replace-fail '$(call soroban_depend_flag,$(proto))' \
+        '$$(printf -- "-Ldependency=%s " $(call soroban_lib_dir,$(proto))/build/*/*/out)'
+
     substituteInPlace src/Makefile.am \
       --replace-fail 'CARGO=cargo +$(RUST_TOOLCHAIN_CHANNEL)' 'CARGO=cargo' \
       --replace-fail \
