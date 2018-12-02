From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager.service not found
Date: Sun, 02 Dec 2018 08:38:48 +0000
Message-ID: <51375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51375
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've configured a `wireguard service` to wait for the network to be online with the following:
```
systemd.services.wireguard-wg0.after = [ "NetworkManager-wait-online.service" ];
systemd.services.wireguard-wg0.requires = [ "NetworkManager-wait-online.service" ];
```
This does work on startup but trying to restart the service gives an error about `NetworkManager.service` not being found.
```
sudo systemctl restart wireguard-wg0.service
Failed to start wireguard-wg0.service: Unit NetworkManager.service not found.
```
I tried using `network-online.target` and while I don't get any error, `wireguard` starts before the network is ready.

### Steps to reproduce

Here is my related config:
```
networking.networkmanager.enable = true;
networking.networkmanager.packages = [ pkgs.networkmanagerapplet  ];
networking.networkmanager.dns = "none";
networking.networkmanager.unmanaged = [ "docker0" ];
networking.nameservers = [ "<IP>" ];

# Wireguard service here

systemd.services.wireguard-wg0.after = [ "NetworkManager-wait-online.service" ];
systemd.services.wireguard-wg0.requires = [ "NetworkManager-wait-online.service" ];
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/store/mz3dkrc21b6mrrzns44xrqjycm9nyq74-18.09.tar.gz`
```
## Additional info

I don't understand why it's works on startup. Right after a reboot:
```
systemctl status wireguard-wg0.service
● wireguard-wg0.service - WireGuard Tunnel - wg0
   Loaded: loaded (/nix/store/83mcrmx466p45aa8zmixkgakkqypjmn0-unit-wireguard-wg0.service/wireguard-wg0.service; enabled; vendor preset: enabled)
   Active: active (exited) since Sun 2018-12-02 09:39:51 CET; 16s ago
  Process: 1161 ExecStart=/nix/store/f8ibavimszr0czkf2p8qbs9pnqskzqr2-unit-script-wireguard-wg0-start (code=exited, status=0/SUCCESS)
 Main PID: 1161 (code=exited, status=0/SUCCESS)

Dec 02 09:39:51 Mimir systemd[1]: Starting WireGuard Tunnel - wg0...
Dec 02 09:39:51 Mimir systemd[1]: Started WireGuard Tunnel - wg0.
```
while It doesn't when trying to restart manually...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51375
