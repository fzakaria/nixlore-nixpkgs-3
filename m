From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] make sure to provide the fixed coffee-script version of 1.12.7 as input to hangupsjs
Date: Tue, 24 Sep 2019 22:43:38 +0000
Message-ID: <69393.patch.836feaa4ab17@nixpkgs.nixlore.dev>
In-Reply-To: <69393@nixpkgs.nixlore.dev>
References: <69393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69393/commits/836feaa4ab177c78f0ed1e0bd6b1990bdae87b17
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/yakyak/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/yakyak/default.nix b/pkgs/applications/networking/instant-messengers/yakyak/default.nix
index 663f34676831..844007384a9f 100644
--- a/pkgs/applications/networking/instant-messengers/yakyak/default.nix
+++ b/pkgs/applications/networking/instant-messengers/yakyak/default.nix
@@ -4,7 +4,7 @@
 let version = "1.5.4-beta-rolling";
     yakyakNpmDeps = nodePackages."yakyakNpmDeps-../../applications/networking/instant-messengers/yakyak";
     hangupsjs = nodePackages."hangupsjs-1.3.8".override(oldAttrs: {
-      buildInputs = oldAttrs.buildInputs ++ [ nodePackages."coffee-script" ];
+      buildInputs = oldAttrs.buildInputs ++ [ nodePackages."coffee-script-1.12.7" ];
     });
 
 in stdenv.mkDerivation rec {
