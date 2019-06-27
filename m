From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard doesn't bring up peers
Date: Thu, 27 Jun 2019 19:33:30 +0000
Message-ID: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using wireguard on a server with several peers added it looks like they aren't brought up properly and since the type is set to "oneshot" it won't even retry. Problem seems to be related to dns not being available.

### Steps to reproduce

1. Setup a WG server somewhere

2. Setup a wg on nixos where the server is set as peer and domain name is used instead of ip address (never tried with ip alone though), like
```
        wg_jl = {
            ips = [ "10.8.0.10/32" ];
            privateKey = "abc";
            peers = [ {
                allowedIPs = [ "10.8.0.0/24" ];
                endpoint = "vpn.domain.tld:51820";
                publicKey = "xyz";
                persistentKeepalive = 25;
            } ];
        };
```
3. Rebuild

4. Reboot

5. Try to ping wg server at 10.8.0.1

--> 100% packet loss

For some reason systemctl does show it as started:
```
● wireguard-wg_jl.service - WireGuard Tunnel - wg_jl                                                                                                                                                                  "servi" 21:05 27-Jun-19
   Loaded: loaded (/nix/store/1jhgf70mi82wv9r8xzi7dgsmhp4kbjrd-unit-wireguard-wg_jl.service/wireguard-wg_jl.service; enabled; vendor preset: enabled)
   Active: active (exited) since Thu 2019-06-27 21:06:58 CEST; 1min 5s ago
  Process: 3089 ExecStart=/nix/store/d3ngi8wjx92d6wsvmw0ln6sg29mxn4qn-unit-script-wireguard-wg_jl-start (code=exited, status=0/SUCCESS)
 Main PID: 3089 (code=exited, status=0/SUCCESS)

Jun 27 21:06:57 servi systemd[1]: Starting WireGuard Tunnel - wg_jl...
Jun 27 21:06:58 servi systemd[1]: Started WireGuard Tunnel - wg_jl.
```
Looking at that start unit file it has this content:
```
#! /nix/store/w9ngash2dw3pvl98ysd79qy2rkkmc8my-bash-4.4-p23/bin/bash -e
modprobe wireguard || true



ip link add dev wg_jl type wireguard

ip address add 10.8.0.10/32 dev wg_jl

wg set wg_jl private-key /nix/store/....-wg-key 

ip link set up dev wg_jl
```
and `ip addr show` also lists the ip:
```
6: wg_jl: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1420 qdisc noqueue state UNKNOWN group default qlen 1000
    link/none 
    inet 10.8.0.10/32 scope global wg_jl
       valid_lft forever preferred_lft forever
```
Looking at the unit files `systemctl list-unit-files | grep wireguard` this pop ups:
```
wireguard-wg_jl-peer-…e66I18brnJTKye\x2bYDXS8iQF-zDc\x3d.service enabled        
wireguard-wg_jl.service                                          enabled 
```
(How to make list-unit-files provide the full name of the file?)

Looking at the status of the peer unit file **systemctl status wireguard-wg_jl-peer-{public key}.service**, this is returned:
```
systemctl status wireguard-wg_jl-peer-{public key}.service 
● wireguard-wg_jl-peer-{public key}.service - WireGuard Peer - wg_jl - {public key}
   Loaded: loaded (/nix/store/f5kp5jammckjcpgjd7r8fa8gh0y5kzrj-unit-wireguard-wg_jl-peer-{public key}.service/wireguard-wg_jl-peer-{public key}.service; enabled>
   Active: failed (Result: exit-code) since Thu 2019-06-27 21:06:59 CEST; 15min ago
  Process: 3206 ExecStart=/nix/store/08ilzr9yicqvb5wz70c3przyl235vy9w-unit-script-wireguard-wg_jl-peer-{public key}-start (code=exited, status=1/FAILURE)
  Process: 3246 ExecStopPost=/nix/store/1j8smpfa9sgib8j4as6lpbsmpz4fcq9k-unit-script-wireguard-wg_jl-peer-{public key}-post-stop (code=exited, status=1/FAILURE)
 Main PID: 3206 (code=exited, status=1/FAILURE)

Jun 27 21:06:59 servi 08ilzr9yicqvb5wz70c3przyl235vy9w-unit-script-wireguard-wg_jl-peer-{public key}-start[3206]: Name or service not known: `vpn.jus-law.ch:51820'
Jun 27 21:06:59 servi 1j8smpfa9sgib8j4as6lpbsmpz4fcq9k-unit-script-wireguard-wg_jl-peer-{public key}-post-stop[3246]: Unable to modify interface: No such device
Jun 27 21:06:58 servi systemd[1]: Starting WireGuard Peer - wg_jl - {public key}...
Jun 27 21:06:59 servi systemd[1]: wireguard-wg_jl-peer-{public key}.service: Main process exited, code=exited, status=1/FAILURE
Jun 27 21:06:59 servi systemd[1]: wireguard-wg_jl-peer-{public key}.service: Control process exited, code=exited, status=1/FAILURE
Jun 27 21:06:59 servi systemd[1]: wireguard-wg_jl-peer-{public key}.service: Failed with result 'exit-code'.
Jun 27 21:06:59 servi systemd[1]: Failed to start WireGuard Peer - wg_jl - {public key}.
```
The unit file **/nix/store/f5kp5jammckjcpgjd7r8fa8gh0y5kzrj-unit-wireguard-wg_jl-peer-{public key}.service/wireguard-wg_jl-peer-{public key}.service** contains:
```
[Unit]
After=wireguard-wg_jl.service
Description=WireGuard Peer - wg_jl - {public key}
Requires=wireguard-wg_jl.service

[Service]
Environment="DEVICE=wg_jl"
Environment="LOCALE_ARCHIVE=/nix/store/fnr9mys8l5224sqc7vgisgb66s5429f4-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/0dlzvjdi3hg1wkqb6bwv1aihrxnkcdv8-iproute2-5.1.0/bin:/nix/store/9nss714lk1g40swq51115a4xnxpzndb5-wireguard-tools-0.0.20190601/bin:/nix/store/i4r7xx7sj1bjgvj9p6dv59f1mb329ivw-coreutils-8.31/bin:/nix/store/dbbv$
Environment="TZDIR=/nix/store/9lyxln5y04lj5vg7npzvid0f8ampva1s-tzdata-2019a/share/zoneinfo"
Environment="WG_ENDPOINT_RESOLUTION_RETRIES=infinity"



ExecStart=/nix/store/08ilzr9yicqvb5wz70c3przyl235vy9w-unit-script-wireguard-wg_jl-peer-{public key}-start
ExecStopPost=/nix/store/1j8smpfa9sgib8j4as6lpbsmpz4fcq9k-unit-script-wireguard-wg_jl-peer-{public key}-post-stop
RemainAfterExit=true
Type=oneshot
```
And the ExecStart **/nix/store/08ilzr9yicqvb5wz70c3przyl235vy9w-unit-script-wireguard-wg_jl-peer-{public key}-start** contains:
```
#! /nix/store/w9ngash2dw3pvl98ysd79qy2rkkmc8my-bash-4.4-p23/bin/bash -e
wg set wg_jl peer {public key} endpoint vpn.domain.tld:51820 persistent-keepalive 25 allowed-ips 10.8.0.0/24
ip route replace 10.5.0.0/24 dev wg_jl table main
```
So, once the system is up and running, I have to re-issue `systemctl restart 'wireguard-wg_jl-peer-{public key}.service'` and then it works.

For some reason those peer unit files aren't properly executed - likely because dns isn't available at that point.

Changein them from oneshot to simple with retry on fail could improve the situation.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09pre183832.20b993ef2c9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(hyper): `""`
 - channels(root): `"nixos-19.09pre183832.20b993ef2c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63869
