From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.moveline-nvim: fix build
Date: Sat, 02 Jan 2027 15:20:34 +0000
Message-ID: <610654.patch.ed33fc965033@nixpkgs.nixlore.dev>
In-Reply-To: <610654@nixpkgs.nixlore.dev>
References: <610654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610654/commits/ed33fc965033f0d88dee54d97170b1cf8471444e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/moveline-nvim/default.nix   | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
index 1bf0ae67349d..5463bac3fdb4 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
@@ -25,6 +25,14 @@ let
 
     postPatch = ''
       ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
+    ''
+    # Fix never type fallback with recent Rust compilers:
+    # https://github.com/mlua-rs/mlua/commit/884a025b521e4b110a6bd733c65a658c5a9e43d2
+    + ''
+      substituteInPlace "$cargoDepsCopy/mlua-0.8.10/src/chunk.rs" \
+        --replace-fail \
+          "self.call(())?;" \
+          "self.call::<_, ()>(())?;"
     '';
 
     env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
