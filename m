From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! diary: init at 0.3
Date: Sun, 14 May 2017 16:06:40 +0000
Message-ID: <25783.patch.af3d1fb4aa34@nixpkgs.nixlore.dev>
In-Reply-To: <25783@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783/commits/af3d1fb4aa34b598aebedf8e89a0851a7a6454fb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diary/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
index 4a53181278a4..4e69b6d4aada 100644
--- a/pkgs/applications/misc/diary/default.nix
+++ b/pkgs/applications/misc/diary/default.nix
@@ -13,12 +13,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses readline ];
 
-  installPhase = ''
+  preInstalledPhase = ''
     mkdir $out/bin -p
     mkdir $out/share/man/ -p
-    PREFIX=$out make install
   '';
 
+  installFlags = [ "PREFIX=\${out}" ];
+
   meta = {
     homepage = "https://github.com/in0rdr/diary";
     description = "Simple CLI diary";
