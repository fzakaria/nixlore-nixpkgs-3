From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitit: Enable rtsopts
Date: Sun, 09 Sep 2018 15:00:04 +0000
Message-ID: <46424.patch.82153ba37662@nixpkgs.nixlore.dev>
In-Reply-To: <46424@nixpkgs.nixlore.dev>
References: <46424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46424/commits/82153ba37662844cf682c4a10032e6e5e885a46e
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c1fb70ee2e6e..b40cbe36eb4a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -84382,6 +84382,7 @@ self: {
          base bytestring directory filepath hslogger HTTP mtl network
          network-uri syb url utf8-string
        ];
+       configureFlags = [ "--ghc-option=-rtsopts" ];
        description = "Wiki using happstack, git or darcs, and pandoc";
        license = "GPL";
        hydraPlatforms = stdenv.lib.platforms.none;
