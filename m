From: "Anders Papitto" <anderspapitto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: fix deprecated use of registry.index config key
Date: Sun, 19 Feb 2017 06:59:43 +0000
Message-ID: <22987.patch.e8aa8cc94be4@nixpkgs.nixlore.dev>
In-Reply-To: <22987@nixpkgs.nixlore.dev>
References: <22987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22987/commits/e8aa8cc94be45103fcd32b5f0bfee4a55eae4080
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://github.com/rust-lang/cargo/commit/8214bb953dee7f529747ce69ff81fe294259a6a0
for the cargo commit which deprecated the registry.index key, and
implements this as a replacement. This gets rid of the error message

warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
---
 pkgs/build-support/rust/fetch-cargo-deps | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
index 54593994990f..89b78547b38d 100755
--- a/pkgs/build-support/rust/fetch-cargo-deps
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -11,8 +11,11 @@ fetchCargoDeps() {
     echo "Using rust registry from $rustRegistry"
 
     cat <<EOF > $out/config
-[registry]
-index = "file://$rustRegistry"
+[source.nix-store-rust-registry]
+registry = "file://$rustRegistry"
+
+[source.crates-io]
+replace-with = "nix-store-rust-registry"
 EOF
 
     export CARGO_HOME=$out
