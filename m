From: "Atkins" <atkins@fstk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove redundant cat in rust build-support
Date: Thu, 25 Jul 2019 17:14:06 +0000
Message-ID: <65385.patch.92f01f35c1ea@nixpkgs.nixlore.dev>
In-Reply-To: <65385@nixpkgs.nixlore.dev>
References: <65385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65385/commits/92f01f35c1ea9d1da34d50a66f32dd1d3368987b
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 94873c32a4e6..674adf873744 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -80,7 +80,6 @@ in stdenv.mkDerivation (args // {
     "linker" = "${ccForHost}"
     ''}
     EOF
-    cat .cargo/config
 
     unset cargoDepsCopy
     export RUST_LOG=${logLevel}
