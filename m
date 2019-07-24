From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Wed, 24 Jul 2019 14:26:45 +0000
Message-ID: <63869.c514655131@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-514655131
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same issue, since #62325.
```
shados@dreamlogic[~] λ sudo systemctl status wireguard-wg0-peer-<peerkey>\\x3d.service
[sudo] password for shados:
● wireguard-wg0-peer-<peerkey>\x3d.service - WireGuard Peer - wg0 - <peerkey>=
   Loaded: loaded (/nix/store/h57211bakrr87xyga7ks45a8jl40dp14-unit-wireguard-wg0-peer-<peerkey>-x3d.service/wireguard-wg0-peer-<peerkey>\x3d.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2019-07-24 23:45:57 AEST; 46s ago
  Process: 9126 ExecStart=/nix/store/m6ik3sfnlk998vss02l473zgn9fs6zv6-unit-script-wireguard-wg0-peer-<peerkey>--x3d-start (code=exited, status=1/FAILURE)
  Process: 9162 ExecStopPost=/nix/store/x5xw5wfj8rj2nkly70l18vhgyyjgn3bg-unit-script-wireguard-wg0-peer-<peerkey>--x3d-post-stop (code=exited, status=1/FAILURE)
 Main PID: 9126 (code=exited, status=1/FAILURE)

Jul 24 23:45:57 dreamlogic systemd[1]: Starting WireGuard Peer - wg0 - <peerkey>=...
Jul 24 23:45:57 dreamlogic m6ik3sfnlk998vss02l473zgn9fs6zv6-unit-script-wireguard-wg0-peer-<peerkey>--x3d-start[9126]: Name or service not known: `<fqdn:port>'
Jul 24 23:45:57 dreamlogic systemd[1]: wireguard-wg0-peer-<peerkey>\x3d.service: Main process exited, code=exited, status=1/FAILURE
Jul 24 23:45:57 dreamlogic x5xw5wfj8rj2nkly70l18vhgyyjgn3bg-unit-script-wireguard-wg0-peer-<peerkey>--x3d-post-stop[9162]: Unable to modify interface: No such device
Jul 24 23:45:57 dreamlogic systemd[1]: wireguard-wg0-peer-<peerkey>\x3d.service: Control process exited, code=exited, status=1/FAILURE
Jul 24 23:45:57 dreamlogic systemd[1]: wireguard-wg0-peer-<peerkey>\x3d.service: Failed with result 'exit-code'.
Jul 24 23:45:57 dreamlogic systemd[1]: Failed to start WireGuard Peer - wg0 - <peerkey>=.

shados@dreamlogic[~] λ sudo systemctl --no-pager cat wireguard-wg0-peer-<peerkey>\\x3d.service
# /nix/store/h57211bakrr87xyga7ks45a8jl40dp14-unit-wireguard-wg0-peer-<peerkey>-x3d.service/wireguard-wg0-peer-<peerkey>\x3d.service
[Unit]
After=wireguard-wg0.service
Description=WireGuard Peer - wg0 - <peerkey>=
Requires=wireguard-wg0.service

[Service]
Environment="DEVICE=wg0"
Environment="LOCALE_ARCHIVE=/nix/store/p7yq8mx8k2mhismy0a10kacn6w7k4r9c-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/9gs2k6xcfddnpff0yraz0l8wz1ijammg-iproute2-5.1.0/bin:/nix/store/7i5yrx5v5dhmglac8hm32cik3jbajsb1-wireguard-tools-0.0.20190702/bin:/nix/store/k8lhqzpaaymshchz8ky3z4653h4kln9d-coreutils-8.31/bin:/nix/store/gjh3a8hqic3bqc2xzj8g2qxwz81wfjxx-findutils-4.6.0/bin:/nix/store/agcay3wmf74qinwshnjqy73w8rxf82hs-gnugrep-3.3/bin:/nix/store/vnyd3wh5i5kj66n9c5b8shzxjjrw22cn-gnused-4.7/bin:/nix/store/wzrglgf7i2zajmm5k53hypgnv3n0z3v6-systemd-242/bin:/nix/store/9gs2k6xcfddnpff0yraz0l8wz1ijammg-iproute2-5.1.0/sbin:/nix/store/7i5yrx5v5dhmglac8hm32cik3jbajsb1-wireguard-tools-0.0.20190702/sbin:/nix/store/k8lhqzpaaymshchz8ky3z4653h4kln9d-coreutils-8.31/sbin:/nix/store/gjh3a8hqic3bqc2xzj8g2qxwz81wfjxx-findutils-4.6.0/sbin:/nix/store/agcay3wmf74qinwshnjqy73w8rxf82hs-gnugrep-3.3/sbin:/nix/store/vnyd3wh5i5kj66n9c5b8shzxjjrw22cn-gnused-4.7/sbin:/nix/store/wzrglgf7i2zajmm5k53hypgnv3n0z3v6-systemd-242/sbin"
Environment="TZDIR=/nix/store/5fj4d8mp2qfdpa86sgfjmjyrm2mfssz7-tzdata-2019a/share/zoneinfo"
Environment="WG_ENDPOINT_RESOLUTION_RETRIES=infinity"



ExecStart=/nix/store/m6ik3sfnlk998vss02l473zgn9fs6zv6-unit-script-wireguard-wg0-peer-<peerkey>--x3d-start
ExecStopPost=/nix/store/x5xw5wfj8rj2nkly70l18vhgyyjgn3bg-unit-script-wireguard-wg0-peer-<peerkey>--x3d-post-stop
RemainAfterExit=true
Type=oneshot
```
Based upon [this comment](https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-336878762), I suspected [this](https://github.com/NixOS/nixpkgs/blob/b9412f4fdb58858717e2a9755763c37f2bd63e65/nixos/modules/config/nsswitch.nix#L24) to be the culprit, but a rebuild with that changed to `NOTFOUND=return` did not resolve the issue.

-------

@zx2c4: From reading #61971, I understand why you wished to improve the retry logic within `wg` instead of relying on external restart logic (especially given the variety of contexts `wg` is used in), but I am not certain that that approach is the best option for NixOS.

My primary concerns are:
1. "permanent" resolution failures aren't necessarily permanent in the broader sense; whether or not to accept them as a dead-end failure condition is a system/context-specific administrative decision
2. Relying on application-specific restart/retry logic instead of the general systemd service management logic makes the service and module implementation less comprehensible, because NixOS hackers are far less likely to already be familiar with the `WG_ENDPOINT_RESOLUTION_RETRIES` environment variable than they are systemd's restart logic

Instead, given `wg` exits with a non-zero error code for the permanent resolution failure codes, the NixOS wireguard peer services could be configured like:
```dosini
Type=simple
Restart=on-failure
```
Can you foresee any issues with this?
