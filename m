From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostname disappears after starting DHCP
Date: Mon, 12 Mar 2018 20:02:15 +0000
Message-ID: <36878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36878
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On xserver applications I was getting `unable to open display ":0.0"` after connecting to the internet. Seemingly after discussion on the #nixos irc, this is because `hostname` which I set to localhost in my config.nix ` networking.hostname="localhost"; ` returns `localhost` but after running `sudo dhclient wlp2s0`, and essentialy connect to the wifi, (useing wpa_supplicant and networkmanager), causes `hostname` to return nothing, and all xorg apps to complain about no display ":0.0"


### Steps to reproduce
sudo wpa_supplicant -B -i wlp2s0 -Dnl80211 -c /etc/wpa_supplicant.conf  
sudo dhclient wlp2s0
firefox
=>  unable to open display ":0.0"`


## Technical details
```
 ~ nix-shell -p nix-info --run "nix-info -m"                        ~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3146.084445b8f38 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre130932.cc4677c36ee, nixos-17.09.3146.084445b8f38"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

ps. a workaround is
`sudo hostname localhost`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36878
