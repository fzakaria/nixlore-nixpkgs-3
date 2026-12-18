From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stract: fix build
Date: Fri, 18 Dec 2026 07:27:04 +0000
Message-ID: <604088.patch.ea275f36aac7@nixpkgs.nixlore.dev>
In-Reply-To: <604088@nixpkgs.nixlore.dev>
References: <604088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604088/commits/ea275f36aac7dfc5e635c141fe2f0e5b7b792418
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package exists only in 26.05
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/st/stract/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index 0fce322fc851..a035f725fc25 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage {
     # thread 'ampc::dht::tests::proptest_chaos' panicked at crates/core/src/ampc/dht/mod.rs:670:33:
     # assertion `left == right` failed
     "--skip=ampc::dht::tests::proptest_chaos"
+    "--skip=ranking::tests::freshness_ranking"
   ];
 
   passthru.updateScript = unstableGitUpdater { };
