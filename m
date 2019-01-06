From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/53] airstrike: link with libm explicitly
Date: Sun, 06 Jan 2019 10:25:04 +0000
Message-ID: <53490.patch.517f2d392ee6@nixpkgs.nixlore.dev>
In-Reply-To: <53490@nixpkgs.nixlore.dev>
References: <53490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53490/commits/517f2d392ee66f9237c553ef795aff8cf650d32c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/airstrike/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/airstrike/default.nix b/pkgs/games/airstrike/default.nix
index a0bbd3b1c671..02ea6f688069 100644
--- a/pkgs/games/airstrike/default.nix
+++ b/pkgs/games/airstrike/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ makeWrapper SDL SDL_image ];
 
+  NIX_LDFLAGS = [
+    "-lm"
+  ];
+
   installPhase = ''
     ls -l
     mkdir -p $out/bin
