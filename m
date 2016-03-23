From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessx: install chessx.desktop file
Date: Wed, 23 Mar 2016 22:30:30 +0000
Message-ID: <14169.patch.6607345d108f@nixpkgs.nixlore.dev>
In-Reply-To: <14169@nixpkgs.nixlore.dev>
References: <14169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14169/commits/6607345d108fcdbde935f697765a579f54dde3be
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chessx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
index dd0fa16b707c..39ec3670e54e 100644
--- a/pkgs/games/chessx/default.nix
+++ b/pkgs/games/chessx/default.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   installPhase = ''
       mkdir -p "$out/bin"
+      mkdir -p "$out/share/applications"
       cp -pr release/chessx "$out/bin"
+      cp -pr unix/chessx.desktop "$out/share/applications"
   '';
 
   meta = with stdenv.lib; {
