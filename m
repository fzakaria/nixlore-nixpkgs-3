From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Mon, 16 Apr 2018 23:47:09 +0000
Message-ID: <38967.c381784516@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-381784516
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here comes the repro (on 48d4cef9d31):
```nix
{ config, pkgs, ... }:

{
  boot.kernelModules = [ "mac80211_hwsim" ];

  networking.networkmanager.enable = true;
  services.xserver.enable = true;
  services.xserver.libinput.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  # services.gnome3.gnome-keyring.enable = true;

  users.extraUsers.guest = {
    isNormalUser = true;
    uid = 1000;
    initialPassword = "";
    extraGroups = ["users" "wheel" "networkmanager"];
  };
}
```
Then the usual:
```
nix-build -E '(with import <nixpkgs/nixos> { configuration = import ./configuration.nix; }; vm)' &&
    rm -vf nixos.qcow2 &&
    ./result/bin/run-nixos-vm
```
And finally inside the VM:
```
nmcli dev wifi hotspot ifname wlan1 ssid Test\ Wifi password testitnow123
```
(I wasn't able to get `hostapd` to work)

From there, you'll see the network appear in the menu but won't be able to connect. Will work fine with `nmtui`.

Uncomment the `services.gnome3.gnome-keyring.enable` line in the config and the password prompt now works fine.
