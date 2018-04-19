From: "Keith Amidon" <keith@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-boxes: comment why propagatedUserEnvPkgs is needed
Date: Thu, 19 Apr 2018 05:11:21 +0000
Message-ID: <39133.patch.060c77540ddf@nixpkgs.nixlore.dev>
In-Reply-To: <39133@nixpkgs.nixlore.dev>
References: <39133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39133/commits/060c77540ddf8ed1192706563118171a337d9d4f
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix
index cd1b565409f2..8ce9617aaae4 100644
--- a/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix
+++ b/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix
@@ -24,6 +24,7 @@ in stdenv.mkDerivation rec {
     meson ninja vala pkgconfig gettext itstool wrapGAppsHook gobjectIntrospection desktop-file-utils
   ];
 
+  # Required for USB redirection PolicyKit rules file
   propagatedUserEnvPkgs = [ spice-gtk ];
 
   buildInputs = [
