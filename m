From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] mate.mate.polkit: move gobjectIntrospection to nativeBuildInputs
Date: Mon, 21 Jan 2019 08:32:32 +0000
Message-ID: <54410.patch.e7ac65c8b151@nixpkgs.nixlore.dev>
In-Reply-To: <54410@nixpkgs.nixlore.dev>
References: <54410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54410/commits/e7ac65c8b151672ba47a0143f46aba1ca8b7ae55
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e26d22c091f187d9551d658bc9398e0de02cec7f)
---
 pkgs/desktops/mate/mate-polkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/mate-polkit/default.nix b/pkgs/desktops/mate/mate-polkit/default.nix
index 678ffe857ff4..e9c2efaa17e4 100644
--- a/pkgs/desktops/mate/mate-polkit/default.nix
+++ b/pkgs/desktops/mate/mate-polkit/default.nix
@@ -10,13 +10,13 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    gobjectIntrospection
     intltool
+    pkgconfig
   ];
 
   buildInputs = [
     gtk3
-    gobjectIntrospection
     libappindicator-gtk3
     libindicator-gtk3
     polkit
