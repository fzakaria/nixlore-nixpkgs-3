From: "Henry" <cryptix@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nitpick: date comment
Date: Tue, 11 Sep 2018 12:51:17 +0000
Message-ID: <46521.patch.b09689564f7b@nixpkgs.nixlore.dev>
In-Reply-To: <46521@nixpkgs.nixlore.dev>
References: <46521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46521/commits/b09689564f7bd6d8a7204e47b5b1df60f4966424
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(will squash these once review is done.)
---
 pkgs/tools/misc/systrayhelper/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/systrayhelper/default.nix b/pkgs/tools/misc/systrayhelper/default.nix
index dac69764ee4b..d3c60d4b8813 100644
--- a/pkgs/tools/misc/systrayhelper/default.nix
+++ b/pkgs/tools/misc/systrayhelper/default.nix
@@ -16,10 +16,12 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  # -X main.date=${date +%F}?
+  # re date: https://github.com/NixOS/nixpkgs/pull/45997#issuecomment-418186178
+  # > .. keep the derivation deterministic. Otherwise, we would have to rebuild it every time.
   buildFlagsArray = [ ''-ldflags=
     -X main.version=v${version}
     -X main.commit=${rev}
+    -X main.date="nix-byrev"
     -s
     -w
   '' ];
