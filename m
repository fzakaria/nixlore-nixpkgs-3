From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] seadrive-gui: replace makeWrapper with wrapProgram
Date: Mon, 12 Aug 2019 20:14:43 +0000
Message-ID: <66540.patch.89b0f88c8b05@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/89b0f88c8b05e0118b5df9ae758e5ccabe5902d4
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clearner solution to allow seadrive-gui to call seadrive-daemon at runtime.
---
 pkgs/applications/networking/seadrive-gui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index e8239cfaa066..522fc7477995 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   # seadrive-daemon implements the actual file syncing,
   # while seadrive-gui is a gui to call and monitor seadrive-daemon
   postInstall = ''
-    makeWrapper ${seadrive-daemon}/bin/seadrive $out/bin/seadrive
+    wrapProgram $out/bin/seadrive-gui --prefix PATH : ${stdenv.lib.makeBinPath [ seadrive-daemon ]}
   '';
 
   meta = with stdenv.lib; {
