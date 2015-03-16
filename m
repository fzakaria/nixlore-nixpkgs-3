From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch gnome-control-center not to override VPN plugin paths.
Date: Mon, 16 Mar 2015 12:35:36 +0000
Message-ID: <6829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6829
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The network-manager vpn plugin configuration files contain the correct absolute paths to the plugin libraries in the store; however upstream (unsuccessfully) tries to find them in a predefined path.

This is how one of the configuration files, `/etc/NetworkManager/VPN/nm-openvpn-service.name`, looks like--the `GNOME/properties` entry is the issue:

```
[VPN Connection]
name=openvpn
service=org.freedesktop.NetworkManager.openvpn
program=/nix/store/ffvgfid1nvj937ps444596avargqwsag-NetworkManager-openvpn-gnome-0.9.8.4/libexec/nm-openvpn-service

[GNOME]
auth-dialog=/nix/store/ffvgfid1nvj937ps444596avargqwsag-NetworkManager-openvpn-gnome-0.9.8.4/libexec/nm-openvpn-auth-dialog
properties=/nix/store/ffvgfid1nvj937ps444596avargqwsag-NetworkManager-openvpn-gnome-0.9.8.4/lib/NetworkManager/libnm-openvpn-properties
supports-external-ui-mode=true
```

Without this patch, when you try to add a VPN connection in gnome-control-center, you get an empty list with "import from file" as the only option since no plugins can be found.  With this patch, I can add an OpenVPN connect and successfully connect.

This seems to be related to #3539.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6829
base-commit: 42ab5ea077f1a7b4ab2d36cc5007af69bb853000
