From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: files in /etc/static get garbage-collected, even though they probably shouldn't
Date: Tue, 04 Sep 2018 11:17:09 +0000
Message-ID: <46036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46036
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a recent switch, some files inside `/etc/NetworkManager/VPN/` started symlinking (through `/etc/static/NetworkManager/VPN/…`) to files not existent in the nix store anymore, most likely because they were garbage collected:

```
find /etc/static/NetworkManager/VPN -type l -exec file {} \;  
/etc/static/NetworkManager/VPN/nm-openvpn-service.name: broken symbolic link to /nix/store/hsvjdxyr90bwvmjvawafd0c6q7604iss-NetworkManager-openvpn-gnome-1.8.4/etc/NetworkManager/VPN/nm-openvpn-service.name
/etc/static/NetworkManager/VPN/nm-vpnc-service.name: broken symbolic link to /nix/store/xqsanh503q996ik102y1xcqcpzmkc854-NetworkManager-vpnc-gnome-1.2.6/etc/NetworkManager/VPN/nm-vpnc-service.name
/etc/static/NetworkManager/VPN/nm-openconnect-service.name: symbolic link to /nix/store/j8niwal0f9ds8h3sgjqnalg3a5gq85w2-NetworkManager-openconnect-gnome-1.2.4/etc/NetworkManager/VPN/nm-openconnect-service.name
/etc/static/NetworkManager/VPN/nm-fortisslvpn-service.name: broken symbolic link to /nix/store/kl67br5c1sl7gclx7z8vrnrj6dzs88hi-NetworkManager-fortisslvpn-gnome-1.2.8/etc/NetworkManager/VPN/nm-fortisslvpn-service.name
/etc/static/NetworkManager/VPN/nm-l2tp-service.name: broken symbolic link to /nix/store/xh3rdjxi2vy8g6j35n0izql7ywpfr974-NetworkManager-l2tp-gnome-1.2.10/etc/NetworkManager/VPN/nm-l2tp-service.name
/etc/static/NetworkManager/VPN/nm-strongswan-service.name: broken symbolic link to /nix/store/c6x2ri8vwls9f3npa6xwsdfrca836w4h-NetworkManager-strongswan-1.4.4/etc/NetworkManager/VPN/nm-strongswan-service.name
/etc/static/NetworkManager/VPN/nm-iodine-service.name: broken symbolic link to /nix/store/gkd0x1lqlyhsm6hhknclh020v51vs2zg-NetworkManager-iodine-gnome-1.2.0/etc/NetworkManager/VPN/nm-iodine-service.name
```

This causes VPN connections to fail to establish, for vpnc for example with the following error message:
`Error: Connection activation failed: The VPN service 'org.freedesktop.NetworkManager.vpnc' was not installed`

Funny thing, `nm-openconnect-service.name` pointing to `/nix/store/j8niwal0f9ds8h3sgjqnalg3a5gq85w2-NetworkManager-openconnect-gnome-1.2.4/etc/NetworkManager/VPN/nm-openconnect-service.name` was not garbage collected.

### Steps to reproduce
Unsure, configuration (stripped) looks like this:

```
services.xserver.enable = true;
services.xserver.desktopManager.gnome3.enable = true;
services.xserver.windowManager.default = "i3";
services.xserver.windowManager.i3.enable = true;
networking.networkmanager.enable =true;
nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
};
```
…and me sometimes gc'ing manually via `nix-collect-garbage -d`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.5, NixOS, 18.09.git.ef1f498 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"home-manager, nixos-18.09pre145524.2a8a5533d18"`
 - channels(flokli): `"nixpkgs-18.09pre149508.5cb9703a8fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46036
