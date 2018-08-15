From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard Interface Setup should be more resilient & user friendly
Date: Wed, 15 Aug 2018 21:02:14 +0000
Message-ID: <41874.c413335571@nixpkgs.nixlore.dev>
In-Reply-To: <41874@nixpkgs.nixlore.dev>
References: <41874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41874#issuecomment-413335571
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue after trying to debug my wireguard setup. My setup is essentialy identical and I get the same error message.

`journalctl -u wireguard-wg0.service`

```
Aug 15 16:57:36 master1 systemd[1]: Starting WireGuard Tunnel - wg0...
Aug 15 16:57:36 master1 wireguard-wg0-start[2975]: RTNETLINK answers: File exists
Aug 15 16:57:36 master1 systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 15 16:57:36 master1 systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
Aug 15 16:57:36 master1 systemd[1]: Failed to start WireGuard Tunnel - wg0.
```

Running the start script that is causing the error results in this output.

`Start script`

```
#! /nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash -e
modprobe wireguard

ip link add dev wg0 type wireguard

ip address add 10.100.0.1/24 dev wg0

wg set wg0 private-key /nix/store/***********************-wg-key  listen-port 51820

wg set wg0 peer ********************= allowed-ips 10.100.0.2/32
wg set wg0 peer ********************= allowed-ips 10.100.0.3/32

ip link set up dev wg0

ip route replace 10.100.0.2/32 dev wg0 table main
ip route replace 10.100.0.3/32 dev wg0 table main
```

`Output`

```
RTNETLINK answers: File exists
RTNETLINK answers: File exists
RTNETLINK answers: Invalid argument
RTNETLINK answers: Invalid argument
```

The offending 2 lines are `ip route replace 10.100.0.2/32 dev wg0 table main`.
