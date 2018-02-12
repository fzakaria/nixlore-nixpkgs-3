From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: add a postInstall phase
Date: Mon, 12 Feb 2018 20:03:40 +0000
Message-ID: <34906.patch.8f579a2b42c3@nixpkgs.nixlore.dev>
In-Reply-To: <34906@nixpkgs.nixlore.dev>
References: <34906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34906/commits/8f579a2b42c30f0591116369972f353502b6bb0b
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
index e36fab36bf97..f1f344ca3c7d 100644
--- a/pkgs/build-support/rust/build-rust-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate.nix
@@ -291,6 +291,7 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
         mkdir -p $out/bin
         cp -P target/bin/* $out/bin # */
       fi
+      runHook postInstall
     '';
 in
 
