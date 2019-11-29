From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update default.nix
Date: Fri, 29 Nov 2019 18:32:52 +0000
Message-ID: <74664.patch.faafc7cd3924@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664/commits/faafc7cd39243a32bfc4b8eaedd682007274b51c
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 7e617b8109ad..9d3de175cbbb 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -67,7 +67,7 @@ let crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverr
 
     # take a list of crates that we depend on and override them to fit our overrides, rustc, release, …
     
-    endencies = map (dep: lib.getLib (dep.override { inherit release verbose crateOverrides; }));
+    makeDependencies = map (dep: lib.getLib (dep.override { inherit release verbose crateOverrides; }));
 
     # crate2nix has a hack for the old bash based build script that did split
     # entries at `,`. No we have to work around that hack.
