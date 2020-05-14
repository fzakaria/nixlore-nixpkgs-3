From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.enableIPv6 is broken
Date: Thu, 14 May 2020 09:33:17 +0000
Message-ID: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The option
```
networking.enableIPv6 = false;
```
Still allows ipv6 connections and ips on my wifi interface, this is a big security concern for people that use a vpn
service which only can route ipv4 and then your ipv6 leaks out. 
[Nixos source](https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/tasks/network-interfaces.nix#L1007)

The strange thing is that if I do a
```
$ sysctl net.ipv6.conf.all.disable_ipv6
net.ipv6.conf.all.disable_ipv6 = 1
 $ sysctl net.ipv6.conf.default.disable_ipv6
net.ipv6.conf.default.disable_ipv6 = 1
```
it reports that all settings are set correctly. The weird thing is
only through a 
```
 $ echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6
```
it starts to ignore ipv6 if I instead execute a
```
$ sysctl -w net.ipv6.conf.default.disable_ipv6=1 
```
it still accepts ipv6 ips.

I also tried to set the interface in question explicitly with
```
boot.kernel.sysctl = {
    "net.ipv6.conf.wlp4s0.disable_ipv6" = true;
 };
```
but without success.

Wifi pci device:
```
04:00.0 Unassigned class [ff00]: Realtek Semiconductor Co., Ltd. RTL8822BE 802.11a/b/g/n/ac WiFi adapter
```
Drivers for that device:
```
rtwpci             
rtw88
```

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.5.19-hardened, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116, nixos-unstable-20.09pre225264.683c68232e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87802
