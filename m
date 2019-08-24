From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.gnome-control-center: build with optimization
Date: Sat, 24 Aug 2019 22:49:24 +0000
Message-ID: <67415.patch.66d79312fd97@nixpkgs.nixlore.dev>
In-Reply-To: <67415@nixpkgs.nixlore.dev>
References: <67415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67415/commits/66d79312fd97c2ac0b250b5a4aacf1bb67b4ab80
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/gnome-control-center/blob/3.32.2/meson.build#L69

Must be done manually with plain buildtype.
---
 pkgs/desktops/gnome-3/core/gnome-control-center/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
index e947f8625c61..d01932ede5d1 100644
--- a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation rec {
     "-Dgnome_session_libexecdir=${gnome-session}/libexec"
   ];
 
+  # Build with optimization
+  # Must be done manually for plain buildtype
+  # https://gitlab.gnome.org/GNOME/gnome-control-center/blob/3.32.2/meson.build#L67
+  NIX_CFLAGS_COMPILE = "-Wp,-D_FORTIFY_SOURCE=2";
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${sound-theme-freedesktop}/share"
