From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Wed, 31 Jan 2018 08:00:24 +0000
Message-ID: <34331.c361853162@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#issuecomment-361853162
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, it's true the the `network-online.target` can be troublesome, I have experienced failures of the network-online.target (see #30904) which broke my system, but I had to fix it because the other services (say unbound), would also fail. Probably, the dhcp should timeout and the system should always reach the `network-online.target` (I think this behaviour is already implemented in systemd-networkd) ?

If I understand the manual correctly, the `after=` _wil_ start the service event if `network-online.target` fails:
>Most importantly, for service units start-up is considered completed for the purpose of Before=/After= when all its configured start-up commands have been invoked and they either failed or reported start-up success.

I propose 3 solutions (assuming the above assumption is correct):
1. Use `After=network-online.target`. And conditionally change the `Requires=` dependency: If address binding is configured, then use `Requires=network-online.target`, else, don't configure the `Requires=` dependency.
2. Use `After=network-online.target`. And use the `Wants=network-online.target` dependency. What this will do is stop sshd if network is stopped, but it will start sshd even if `network-online.target` fails.
3. Use `After=network-online.target`, and don't use either `Requires=` nor `Wants=`. After discussing this issue, I think this the best option (it seems to be the choice that ArchLinux made, for example).

In the end, I think we need to implement at least one of these options, because, in the current setup, the _sshd_ will fail to start if address binding is configured (which caused me quite a bit of trouble when I upgraded to 17.09 and had to revert to the serial console).

What do you think is the best course of action ?
