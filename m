From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix #48917 by setting SYSTEMD_TIMEDATED_NTP_SERVICES
Date: Fri, 02 Nov 2018 13:55:20 +0000
Message-ID: <48919.c435387614@nixpkgs.nixlore.dev>
In-Reply-To: <48919@nixpkgs.nixlore.dev>
References: <48919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48919#issuecomment-435387614
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b The semantics of `SYSTEMD_TIMEDATED_NTP_SERVICES` are that it is actually a colon-separated list of service names, each of represents an NTP service, and returns `true` if any of those services are running. Therefore, the normal setup is something like

`SYSTEMD_TIMEDATED_NTP_SERVICES=ntpd.service:chronyd.service:systemd-timesyncd.service`

And `timedatectl` just looks to find and ensure one of these is active.

In our case the NixOS modules for various services are exclusive; enabling multiple ones will probably have weird results because they use `mkForce false` to disable other daemons.
