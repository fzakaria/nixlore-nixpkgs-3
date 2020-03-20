From: "Manfred Endres" <2523575+Larusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/tools/build-managers/gdub/default.nix
Date: Fri, 20 Mar 2020 10:31:15 +0000
Message-ID: <82989.patch.e534c989e39d@nixpkgs.nixlore.dev>
In-Reply-To: <82989@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989/commits/e534c989e39da81eb247140bae2cd503963f0745
X-GitHub-Login: Larusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/build-managers/gdub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
index f8e0bc1ffb56..5124bd415a5c 100644
--- a/pkgs/development/tools/build-managers/gdub/default.nix
+++ b/pkgs/development/tools/build-managers/gdub/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   phases = "installPhase";
 
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
     outdir=$out/share/gdub/bin
     mkdir -p $outdir
