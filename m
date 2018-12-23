From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tinc on 19.03pre162671 fails to start sub-system-net-devices-tinc.<netname>.device on boot, takes 1m30s to cancel
Date: Sun, 23 Dec 2018 03:01:52 +0000
Message-ID: <52717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52717
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Tinc on NixOS with the unstable channel fails to start the `sub-system-net-devices-tinc.<netname>.device` on boot, which adds an extra 1m30s to startup. Tinc still works correctly, though: I have a `tinc.<netname>` in `ifconfig`, and I can log in to my remote server.

Switching back to nixos-18.09 fixes this problem -- maybe this is just a situation where provisioning the device doesn't need to happen anymore? I'm wondering if someone could help propose a workaround for my particular case since I need to track unstable, but adding an extra 1m30s to each startup can get... frustrating : (

I'm not sure if this is https://github.com/NixOS/nixpkgs/issues/27070 -- provisioning the device always times out, but never fails. Everything is also very consistent. I'm not particularly affluent with network devices, but can try to debug, fix, or verify a fix if given some pointers.

### Steps to reproduce
Upgrade nixos channel to track unstable, reboot.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.9, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6, nixos-unstable-19.03pre162671.44b02b52ea6, nixpkgs-18.09-18.09.1763.fbb7dbdb95d, nixpkgs-unstable-19.03pre161900.61c3169a0e1"`
 - channels(stites): `"nixpkgs-19.03pre161810.70488665fae, nixpkgs-18.09-18.09.1651.4f3446f2991, nixpkgs-unstable, nixos-18.09-18.09.1446.db561c90ef3"`
 - nixpkgs: `/home/stites/.nix-defexpr/channels/nixpkgs`

Extra details:
 - tinc version: `1.1pre17`

--
As with https://github.com/NixOS/nixpkgs/issues/27070, CCing the tinc mainainers and tinc service file commiters: @wkennington @ericsagnes @fadenb @joachifm @tg-x @nh2 @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52717
