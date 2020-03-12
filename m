From: "Adam Avramov" <adam.b.avramov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] airwave: add qt5.wrapQtAppsHook
Date: Thu, 12 Mar 2020 04:40:05 +0000
Message-ID: <82380.patch.1a43ed49dac5@nixpkgs.nixlore.dev>
In-Reply-To: <82380@nixpkgs.nixlore.dev>
References: <82380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82380/commits/1a43ed49dac5419e146d0c6f6da1b678c1fbf388
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Replacing `multiStdenv.mkDerivation` with `qt5.makeDerivation` is not an option, making this one out of 2 derivations in nixpkgs to depend on `multiStdenv`.
* However, adding `qt5.wrapQtAppsHook` to `nativeBuildInputs` is enough for the derivation to build; the resulting `airwave-manager` binary finds its runtime dependencies successfully.
* Next: let's try bridging an actual plugin.
---
 pkgs/applications/audio/airwave/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
index 6b6930d00e24..0bf1fa658f8f 100644
--- a/pkgs/applications/audio/airwave/default.nix
+++ b/pkgs/applications/audio/airwave/default.nix
@@ -41,7 +41,7 @@ multiStdenv.mkDerivation {
 
   src = airwave-src;
 
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [ cmake makeWrapper qt5.wrapQtAppsHook ];
 
   buildInputs = [ file libX11 qt5.qtbase wine-xembed ];
 
