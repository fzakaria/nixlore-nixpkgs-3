From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] Fix mpd on darwin
Date: Wed, 13 Mar 2019 22:35:14 +0000
Message-ID: <57608.patch.3892c8f14ae3@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/3892c8f14ae372d57e3dca9cfd1b33c6daef80fa
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index f7a134fe6cd3..717f6baf2e2e 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -82,7 +82,7 @@ let
   # using libmad to decode mp3 files on darwin is causing a segfault -- there
   # is probably a solution, but I'm disabling it for now
   platformMask = lib.optionals stdenv.isDarwin [ "mad" "pulse" "jack" "nfs" "smb" ]
-              ++ lib.optionals (!stdenv.isLinux) [ "alsa" ];
+              ++ lib.optionals (!stdenv.isLinux) [ "alsa" "systemd" ];
   features_ = lib.subtractLists platformMask features;
 
 in stdenv.mkDerivation rec {
@@ -98,8 +98,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ glib boost ]
     ++ (lib.concatLists (lib.attrVals features_ featureDependencies))
-    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreAudioKit
-    ++ lib.optional stdenv.isLinux systemd;
+    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.AudioToolbox;
 
   nativeBuildInputs = [ meson ninja pkgconfig ];
 
