From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use dashes consistently in GNOME package names
Date: Mon, 18 Dec 2017 12:49:33 +0000
Message-ID: <32804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following ~~script~~ abomination should work but the result still needs to be manually checked.
```bash
#!/usr/bin/env bash
underscored=$(grep -oP '\w+(_\w+){1,}' pkgs/desktops/gnome-3/default.nix | sort | uniq)
underscored="$underscored
gupnp_av
gupnp_dlna
gupnp_igd
gnome_doc_utils
glib_networking
at_spi2_core
at_spi2_atk
gtk_doc
json_glib
spice_gtk
spice_protocol
telepathy_glib
telepathy_farstream
telepathy_qt
telepathy_gabble
telepathy_haze
telepathy_logger
telepathy_mission_control
telepathy_salut
telepathy_idle
libcanberra_gtk3
hicolor_icon_theme
dbus_glib
networkmanager_openvpn
networkmanager_pptp
networkmanager_vpnc
networkmanager_openconnect
networkmanager_fortisslvpn
networkmanager_l2tp
networkmanager_iodine
mobile_broadband_provider_info
p11_kit"
dashed=$(echo "$underscored" | sed 's/_/-/g')
replacer=$(paste -d / <(echo "$underscored") <(printf "$dashed") | sed 's#/#\\b/#g' | sed 's#\(.*\)#s/\\b\1/g#' | tr "\n" ";")
fixes="s/vala-0-38/vala_0_38/g;"
git grep -lP "$underscored" | xargs sed -i "$replacer$fixes"
```
Not fixed due to too many false matches: `gdk_pixbuf`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32804
