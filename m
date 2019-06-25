From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DNS: regular problems again (unknown/captive APs)
Date: Tue, 25 Jun 2019 00:18:49 +0000
Message-ID: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just can't seem to escape network/dns oddities in my NixOS laptop. I don't know exactly what's going on, so I'm going to try to coherently dump what I know and think is relevant:

0. I use NetworkManager.

1. I started traveling two weeks ago. I noticed that my NixOS box was virtually unusable on most wifi networks I connected to.

2. Sometimes *nothing* would work - couldn't trigger a captive portal (I know neverssl.com to trigger an http redirect), couldn't hit DNS on 1.1.1.1/8.8.8.8, etc.

3. Mostly noticed that DNS would work JUST FINE when trying `dig @{router_ip} somehost.com` 

4. Noticed that basically all of my problems would go away if I merely replaced the contents of /etc/resolv.conf to point at the router.

5. I disabled `systemd-resolved` in my nixos config and basically all of these problems disappeared.

BUT, now we're back to the original issue, somehow, sort of? The usual suspect (restart NSCD) has not helped, but I keep finding myself in this case:

1. I have Firefox open, everything seems to be more or less working. I hadn't tried Github, but gmail, mozilla's bugtracker, riot, all worked fine. They weren't pre-existing tabs either, I opened them AFTER connecting to this current wifi network.  (It's also unlikely they were cached, this was a completely clean session/boot after having been in Windows)

2. I can't `git pull` from github. Flat out can't, I get: `ssh: Could not resolve hostname github.com: Name or service not known`

3. `nmtui` -> disconnect -> connect (same network)

4. `git pull` works just fine

I can't think of anything I'm doing that is abnormal. Does anyone have any debugging tips. I can live with this (weird dns issues -> check systemd-resolved OR check nscd OR try reconnecting == 100% unblock rate), but it's not ideal.

## Questions

1. Is `nm` + `systemd-resolved` a supported configuration, upstream? In NixOS?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63754
