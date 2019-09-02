From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating a wifi hotspot doesn't work
Date: Mon, 02 Sep 2019 17:10:15 +0000
Message-ID: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Creating a secured wifi hotspot (i.e. following the instructions here:https://unix.stackexchange.com/questions/234552/create-wireless-access-point-and-share-internet-connection-with-nmcli) Doesn't work: The attempt to bring the connection up fails with
'Error: Connection activation failed: 802.1X supplicant took too long to authenticate'.

This seems to me related to this bug:
https://bugzilla.redhat.com/show_bug.cgi?id=1518190
https://forums.fedoraforum.org/showthread.php?322184-nmcli-(NetworkManager)-create-AP-(with-wpa-psk)-doesn-t-work

I tried downgrading my kernel version but had the same error with 4.14 and 4.9

### Steps to reproduce

1. have networking.networkmanager.enable = true;
2. Be connected to Ethernet and have an AP-capable WLAN chipset
3. Try to create a secured hotspot i.e. with `nmcli dev wifi hotspot ifname <wireless-iface-name> ssid test password "test1234"`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.188, NixOS, 19.03.173266.bd1358fed9d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67956
