From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Thu, 06 Aug 2020 16:26:59 +0000
Message-ID: <86273.c670034548@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-670034548
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm completely baffled. Of course `multi-user.target` should want networking; that means simply that to have a basic, usable system (not necessarily a graphical one), the network should be brought online. **That's a sane default.**

If some systems (or nixos tests) desire a different configuration, they should override it.

> The main issue as I see it, is that while we can use upstream's units, the [Install] section is not used and therefore has to be specified in nixos, so over time we slowly drifting away from what upstream recommends.

I would be astonished if systemd upstream are recommending that we distribute to our users an operating system distribution that doesn't enable networking by default.

Searching their unit files, I can't find `network-online.target`, and the docs suggest it's not on by default (huh), but `multi-user.target` _does_ transitively want `network.target`: https://github.com/systemd/systemd/blob/cabc1c6d7adae658a2966a4b02a6faabb803e92b/units/systemd-networkd.service.in

The question of whether it should want `network.target` or `network-online.target` is, as far as I can tell, a matter of style, since services required to bring up the network should* be wanted by `network.target`, and any service that orders after `network-online.target` should also want `network-online.target`. (If they don't they should be fixed!)

*Well, it looks like that's how their setup works. `dhcpcd` needs to order after `network.target` because it needs to wait for wireless. So it wouldn't work for us; that is to say, we aren't using systemd-networkd by default, so the unit ordering they ship is moot.

> This decreases my boot time from ~9s to ~5s.

How is everyone measuring this? The output of `systemd-analyze`? If so, all that's telling you is that it takes less time to reach a smaller set of requirements. Those requirements aren't necessarily making _you_ wait. If your stopwatch is telling you that there's less wall time from pressing the power button to getting your desktop, that's what counts.

The important question is: what _services_ are ordered _after_ `network-online.target`?
If your desktop session is not here, then your desktop session is not waiting for it.
```
$ systemctl list-dependencies network-online.target --before 
network-online.target
● ├─noip.service
● ├─multi-user.target
● │ ├─graphical.target
● │ │ └─shutdown.target
● │ └─shutdown.target
● └─shutdown.target
```
