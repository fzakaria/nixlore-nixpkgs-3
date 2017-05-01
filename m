From: "Moritz Drexl" <mdrexl@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript: remove pinned dependencies in hackage2nix config
Date: Mon, 01 May 2017 16:57:05 +0000
Message-ID: <25399.patch.473a9be1c2e0@nixpkgs.nixlore.dev>
In-Reply-To: <25399@nixpkgs.nixlore.dev>
References: <25399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25399/commits/473a9be1c2e07b65e5798fab2263c9f612176a0c
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies were added for purescript 0.10.7 and are no longer needed since
the override is gone.
---
 .../haskell-modules/configuration-hackage2nix.yaml         | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index d2c2e27cc650..65a0042f0ece 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2454,13 +2454,6 @@ extra-packages:
   - transformers == 0.4.3.*             # the latest version isn't supported by mtl yet
   - vector < 0.10.10                    # newer versions don't work with GHC 6.12.3
   - zlib < 0.6                          # newer versions break cabal-install
-  - aeson == 0.11.3.0                   # purescript 0.10.7
-  - bower-json == 1.0.0.1               # purescript 0.10.7
-  - optparse-applicative == 0.13.1.0    # purescript 0.10.7
-  - http-client == 0.4.31.2             # purescript 0.10.7
-  - http-client-tls == 0.2.4.1          # purescript 0.10.7
-  - pipes == 4.2.0                      # purescript 0.10.7
-  - websockets == 0.9.8.2               # purescript 0.10.7
 
 package-maintainers:
   peti:
