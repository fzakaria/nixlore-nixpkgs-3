From: "Puck Meerburg" <puck@puckipedia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: fix notifications
Date: Wed, 12 Feb 2020 22:40:28 +0000
Message-ID: <79950.patch.a4cddd0ae570@nixpkgs.nixlore.dev>
In-Reply-To: <79950@nixpkgs.nixlore.dev>
References: <79950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79950/commits/a4cddd0ae5705820f83167e291ad73e48a2a9d20
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b3e5db5d364d278791f84979ea084e74a76debe)
---
 .../networking/instant-messengers/signal-desktop/default.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index be1fe96526c3..ba56648fefc0 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -80,6 +80,7 @@ in stdenv.mkDerivation rec {
 
   runtimeDependencies = [
     systemd.lib
+    libnotify
   ];
 
   unpackPhase = "dpkg-deb -x $src .";
