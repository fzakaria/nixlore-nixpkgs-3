From: "Fahad Sadah" <92872+fahadsadah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome3: get keyboard layout(s) from xkb
Date: Sun, 24 Dec 2017 00:14:48 +0000
Message-ID: <33022.patch.7a6cf6791024@nixpkgs.nixlore.dev>
In-Reply-To: <33022@nixpkgs.nixlore.dev>
References: <33022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33022/commits/7a6cf6791024baf9497bf1e2622447567dc06993
X-GitHub-Login: fahadsadah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index d2c856fc9332..624869062c83 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -39,6 +39,9 @@ let
        [org.gnome.desktop.screensaver]
        picture-uri='${pkgs.nixos-artwork.wallpapers.gnome-dark}/share/artwork/gnome/Gnome_Dark.png'
 
+       [org.gnome.desktop.input-sources]
+       sources='[]'
+
        ${cfg.extraGSettingsOverrides}
      EOF
 
