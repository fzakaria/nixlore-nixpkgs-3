From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Mon, 03 Jun 2019 11:40:16 +0000
Message-ID: <62325.c498222277@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-498222277
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem the peer unit files are properly created - but not called by the current unit files:

```
cd /etc/systemd/sytem
ls -l *wireguard*
```
results in:
```
wireguard-wg_hb-peer-quHqlmRZb2J\x2bg2V5GgOXqERaVLYjx5vAUMgYLIgqo2U\x3d.service
wireguard-wg_hb.service
wireguard-wg_home-peer-aSzrILnaPQJ5lIMekIvGi6tsTQqgluazvhcjcwFQsFg\x3d.service
wireguard-wg_home-peer-b7m83\x2bqXz1LAGPVRrWeJ0c0AQYEKRb4VL67w1OOliVw\x3d.service
wireguard-wg_home-peer-CXgaSD\x2b4zhH2aHwCxMsAeCQqkWsz\x2bf95m10bWeBhNA8\x3d.service
wireguard-wg_home-peer-fUKlG8Rb0eHSUJYVbkHtrWuX7\x2b6XM0u\x2b5NLmygCcVBA\x3d.service
wireguard-wg_home-peer--LaoVQ2sjnk66d2RQiOn1ImMBxcMDnz7o1Virq2hLRk\x3d.service
wireguard-wg_home-peer-lcYd1Q2yX-UHW08fqI-AWJLK-wUzj5meJ0q3F8zlQiE\x3d.service
wireguard-wg_home-peer-pRuFE4CYInp7VHQre66I18brnJTKye\x2bYDXS8iQF-zDc\x3d.service
wireguard-wg_home.service
wireguard-wg_jl-peer-pRuFE4CYInp7VHQre66I18brnJTKye\x2bYDXS8iQF-zDc\x3d.service
wireguard-wg_jl.service
wireguard-wg_ons-peer-enDIyyZaperJVAk-GxsTEHx-VlxCEZ9PM1uCvoO-Km8\x3d.service
wireguard-wg_ons.service
```

Looking at `wireguard-wg_hb.service` it returns:

```
[Unit]
After=network.target network-online.target
Description=WireGuard Tunnel - wg_hb
Requires=network-online.target

[Service]
Environment="DEVICE=wg_hb"
Environment="LOCALE_ARCHIVE=/nix/store/wzrv1xk177p4zazzv26288c936375c23-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/yi7zbr0fs6622j56iwfi4446cg7k2f5j-kmod-26/bin:/nix/store/awszgbq1w4fqkg4slkl95544sg20v50v-iproute2-5.1.0/bin:/nix/store/a45vrxj0rybi9pagdx914j4wdpvpz480-wireguard-tools-0.0.20190601/bin:/nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/bin:/nix/store/s1n4vl1f3in3nacalrc3xam0vyzpsfvs-findutils-4.6.0/bin:/nix/store/7d9bi31h40hky30f5scqx7r6wn311ain-gnugrep-3.3/bin:/nix/store/qg4qbkbca7qapfzpa8p991yjf944fc3w-gnused-4.7/bin:/nix/store/v5zabkifl190b69lp92wsssn8zdp8370-systemd-239.20190219/bin:/nix/store/yi7zbr0fs6622j56iwfi4446cg7k2f5j-kmod-26/sbin:/nix/store/awszgbq1w4fqkg4slkl95544sg20v50v-iproute2-5.1.0/sbin:/nix/store/a45vrxj0rybi9pagdx914j4wdpvpz480-wireguard-tools-0.0.20190601/sbin:/nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/sbin:/nix/store/s1n4vl1f3in3nacalrc3xam0vyzpsfvs-findutils-4.6.0/sbin:/nix/store/7d9bi31h40hky30f5scqx7r6wn311ain-gnugrep-3.3/sbin:/nix/store/qg4qbkbca7qapfzpa8p991yjf944fc3w-gnused-4.7/sbin:/nix/store/v5zabkifl190b69lp92wsssn8zdp8370-systemd-239.20190219/sbin"
Environment="TZDIR=/nix/store/62wblqsm4pfs5yqsi92g82lwmspgyprh-tzdata-2019a/share/zoneinfo"



ExecStart=/nix/store/4gjzpinpamy8zs0xdbnmdafhvd7hrfpm-unit-script-wireguard-wg_hb-start 
ExecStopPost=/nix/store/2a0jyj2zkgr7gllr63mmxd44n08v5034-unit-script-wireguard-wg_hb-post-stop
RemainAfterExit=true
Type=oneshot
```


Looking at the ExecStart file `/nix/store/4gjzpinpamy8zs0xdbnmdafhvd7hrfpm-unit-script-wireguard-wg_hb-start`, we'll get this output:
```
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
modprobe wireguard



ip link add dev wg_hb type wireguard

ip address add 10.100.200.2/32 dev wg_hb

wg set wg_hb private-key /nix/store/83pnx2jmkdx6y0qy28c2glzhbypcgkjf-wg-key 

ip link set up dev wg_hb
```
but as said before, two instructions for the peer (in this case the server peer) are missing. However, in `/etc/systemd/system` we also have the peer unit file for the wg_hb interface: `wireguard-wg_hb-peer-quHqlmRZb2J\x2bg2V5GgOXqERaVLYjx5vAUMgYLIgqo2U\x3d.service` with this content:
```
[Unit]
After=wireguard-wg_hb.service
Description=WireGuard Peer - wg_hb - [...]
Requires=wireguard-wg_hb.service

[Service]
Environment="DEVICE=wg_hb"
Environment="LOCALE_ARCHIVE=/nix/store/wzrv1xk177p4zazzv26288c936375c23-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/awszgbq1w4fqkg4slkl95544sg20v50v-iproute2-5.1.0/bin:/nix/store/a45vrxj0rybi9pagdx914j4wdpvpz480-wireguard-tools-0.0.20190601/bin:/nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/bin:/nix/store/s1n4vl1f3in3nacalrc3xam0vyzpsfvs-findutils-4.6.0/bin:/nix/store/7d9bi31h40hky30f5scqx7r6wn311ain-gnugrep-3.3/bin:/nix/store/qg4qbkbca7qapfzpa8p991yjf944fc3w-gnused-4.7/bin:/nix/store/v5zabkifl190b69lp92wsssn8zdp8370-systemd-239.20190219/bin:/nix/store/awszgbq1w4fqkg4slkl95544sg20v50v-iproute2-5.1.0/sbin:/nix/store/a45vrxj0rybi9pagdx914j4wdpvpz480-wireguard-tools-0.0.20190601/sbin:/nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/sbin:/nix/store/s1n4vl1f3in3nacalrc3xam0vyzpsfvs-findutils-4.6.0/sbin:/nix/store/7d9bi31h40hky30f5scqx7r6wn311ain-gnugrep-3.3/sbin:/nix/store/qg4qbkbca7qapfzpa8p991yjf944fc3w-gnused-4.7/sbin:/nix/store/v5zabkifl190b69lp92wsssn8zdp8370-systemd-239.20190219/sbin"
Environment="TZDIR=/nix/store/62wblqsm4pfs5yqsi92g82lwmspgyprh-tzdata-2019a/share/zoneinfo"
Environment="WG_ENDPOINT_RESOLUTION_RETRIES=infinity"



ExecStart=/nix/store/nsg799adgzjnahhzch1a3k4r4mp9kkb1-unit-script-wireguard-wg_hb-peer-quHqlmRZb2J--x2bg2V5GgOXqERaVLYjx5vAUMgYLIgqo2U--x3d-start 
ExecStopPost=/nix/store/1pjhjl6xbf40vxkjs4zkligavmrqz0xp-unit-script-wireguard-wg_hb-peer-quHqlmRZb2J--x2bg2V5GgOXqERaVLYjx5vAUMgYLIgqo2U--x3d-post-stop
RemainAfterExit=true
Type=oneshot
```
Looking there at the ExecStart file `/nix/store/nsg799adgzjnahhzch1a3k4r4mp9kkb1-unit-script-wireguard-wg_hb-peer-quHqlmRZb2J--x2bg2V5GgOXqERaVLYjx5vAUMgYLIgqo2U--x3d-start` it contains:
```
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
wg set wg_hb peer [...] endpoint [...]:51820 persistent-keepalive 25 allowed-ips 10.100.200.0/24
ip route replace 10.100.200.0/24 dev wg_hb table main
```
So that's the missing part. When running those two commands, the tunnel now works.

But no idea where the peer unit file also should be called from
