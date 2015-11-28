From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] morituri: add CDDB dependency
Date: Sat, 28 Nov 2015 07:31:32 +0000
Message-ID: <11318.patch.50532874faa8@nixpkgs.nixlore.dev>
In-Reply-To: <11318@nixpkgs.nixlore.dev>
References: <11318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11318/commits/50532874faa8793cabcd7f2cda6d065c1e89415e
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/morituri/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/morituri/default.nix b/pkgs/applications/audio/morituri/default.nix
index 4dc150d0642d..a6e02af958c5 100644
--- a/pkgs/applications/audio/morituri/default.nix
+++ b/pkgs/applications/audio/morituri/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
   pythonPath = [
     pygobject gst_python pythonPackages.musicbrainzngs
     pythonPackages.pycdio pythonPackages.pyxdg setuptools
+    pythonPackages.CDDB
   ];
 
   buildInputs = [
