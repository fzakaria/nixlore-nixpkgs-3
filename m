From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! pms: init at 0.42
Date: Sun, 22 Dec 2019 20:54:39 +0000
Message-ID: <76188.patch.98b20a30dc78@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188/commits/98b20a30dc788d6ad8ce424359effebd77f56113
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pms/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/pms/default.nix b/pkgs/applications/audio/pms/default.nix
index 695998f10c07..4b1aaa1e9b4e 100644
--- a/pkgs/applications/audio/pms/default.nix
+++ b/pkgs/applications/audio/pms/default.nix
@@ -1,12 +1,13 @@
 { stdenv
-, buildGoModule
+, buildGoPackage
 , fetchFromGitHub
 , go
 , ncurses
+, ...
 }:
 
-buildGoModule rec {
-  pname = "pms";
+buildGoPackage rec {
+  name = "pms-${version}";
   version = "0.42";
 
   src = fetchFromGitHub {
@@ -16,9 +17,8 @@ buildGoModule rec {
     sha256 = "1ckfgmq7wk91fzhzimab47lypdba7084ynyqyx9z1jg1zjgs68nn";
   };
 
-#  nativeBuildInputs = [ go ];
-
-  modSha256 = "01xbv4zfhii0g41cy0ycfpkkxw6nnd4ibavic6zqw30j476jnm2x";
+  goDeps = ./deps.nix;
+  goPackagePath = "github.com/ambientsound/pms";
 
   meta = with stdenv.lib; {
     description = "Practical Music Search is an interactive Vim-like console client for the Music Player Daemon";
