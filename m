From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/immich: update vectorchord's cargo-pgrx override
Date: Wed, 16 Dec 2026 18:02:22 +0000
Message-ID: <603312.patch.bd8a21dc411f@nixpkgs.nixlore.dev>
In-Reply-To: <603312@nixpkgs.nixlore.dev>
References: <603312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603312/commits/bd8a21dc411f6470537678b16af91a9838fc9fab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by https://github.com/NixOS/nixpkgs/pull/591118

(cherry picked from commit 8c76968671874daec1f277ca8a52b0f6ac0a9be7)
---
 nixos/tests/web-apps/immich-vectorchord-reindex.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
index da808cf64a8e..c709b873fbcb 100644
--- a/nixos/tests/web-apps/immich-vectorchord-reindex.nix
+++ b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
@@ -25,7 +25,7 @@
           # See version number at https://github.com/tensorchord/VectorChord/blob/1.1.0/crates/vchordrq/src/tuples.rs#L23
           vectorchord =
             (ps.vectorchord.override {
-              cargo-pgrx_0_17_0 = pkgs.cargo-pgrx_0_16_0;
+              cargo-pgrx_0_19_4 = pkgs.cargo-pgrx_0_16_0;
             }).overrideAttrs
               (
                 finalAttrs: _: {
