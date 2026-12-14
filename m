From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] gnome-session: make /run/current-system/sw/share the first dir in XDG_DATA_DIRS
Date: Mon, 14 Dec 2026 21:29:08 +0000
Message-ID: <602501.patch.75ccc3590f35@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/75ccc3590f35139e64220192932c83421472ad93
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Phosh defaulting to the GNOME desktop portal instead of the
Phosh desktop portal.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/gn/gnome-session/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index 3a5afa1994dc..773d196b6c78 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       --suffix XDG_DATA_DIRS : "${gnome-shell}/share"
       --suffix XDG_CONFIG_DIRS : "${gnome-settings-daemon}/etc/xdg"
+      # xdp-desktop-portal.service doesn't seem to load the
+      # Phosh portal when `/run/current-system/sw/share` is at
+      # the end of $XDG_DATA_DIRS. (Bug?)
+      --prefix XDG_DATA_DIRS : "/run/current-system/sw/share"
     )
   '';
 
