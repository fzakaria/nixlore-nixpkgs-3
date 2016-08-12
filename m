From: "Mike Cooper" <mythmon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-bin: Add libxcb to build inputs
Date: Fri, 12 Aug 2016 16:45:47 +0000
Message-ID: <17700.patch.41f447fe1ea9@nixpkgs.nixlore.dev>
In-Reply-To: <17700@nixpkgs.nixlore.dev>
References: <17700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17700/commits/41f447fe1ea94e1ed074626251e527f229a217e8
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for future versions of Firefox, and makes external
packaging of prerelease versions of Firefox much easier.
---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index e1e603b28fd7..d782f4a7b536 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -17,6 +17,7 @@
 , gtk3
 , libX11
 , libXScrnSaver
+, libxcb
 , libXcomposite
 , libXdamage
 , libXext
@@ -90,6 +91,7 @@ stdenv.mkDerivation {
       libX11
       libXScrnSaver
       libXcomposite
+      libxcb
       libXdamage
       libXext
       libXfixes
