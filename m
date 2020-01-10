From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3: add passthru.providedSessions
Date: Fri, 10 Jan 2020 02:09:36 +0000
Message-ID: <77410.patch.63fd4c89f010@nixpkgs.nixlore.dev>
In-Reply-To: <77410@nixpkgs.nixlore.dev>
References: <77410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77410/commits/63fd4c89f010b20914c471873edcd65d8d30878a
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index 403d9939e134..883981ac82bb 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
+  passthru.providedSessions = [ "i3" "i3-with-shmlog" ];
+
   meta = with stdenv.lib; {
     description = "A tiling window manager";
     homepage    = "https://i3wm.org";
