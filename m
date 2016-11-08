From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.download-curl: update Hackage revision
Date: Tue, 08 Nov 2016 00:51:19 +0000
Message-ID: <20247.patch.d0f12576d8fa@nixpkgs.nixlore.dev>
In-Reply-To: <20247@nixpkgs.nixlore.dev>
References: <20247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20247/commits/d0f12576d8fa77ccedb1d1c67e2f9c41250d7005
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build failure caused by a new version of tagsoup
that broke download-curl's dependency bounds

Fixes issue #20141. Backports a minimal change from the regular
Hackage import on master.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 20710761e8c1..d488d9741f3e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -55060,8 +55060,8 @@ self: {
        pname = "download-curl";
        version = "0.1.4";
        sha256 = "950ede497ff41d72875337861fa41ca3e151b691ad53a9ddddd2443285bbc3f1";
-       revision = "1";
-       editedCabalFile = "7e6df1d4f39879e9b031c8ff5e2f6fd5be3729cc40f7515e117ac0b47ed3f675";
+       revision = "2";
+       editedCabalFile = "d4df109a694aacf11814f7d0ea8df2aa6b187ea894f1e6ae1bddae635f0a4e0c";
        libraryHaskellDepends = [ base bytestring curl feed tagsoup xml ];
        homepage = "http://code.haskell.org/~dons/code/download-curl";
        description = "High-level file download based on URLs";
