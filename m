From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Mon, 06 Aug 2018 22:59:37 +0000
Message-ID: <44524.c410879105@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410879105
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked all mentioned distributions here and indeed all of their configured static and dynamic networking setup is ordered before `network.target`. All do ensure that `network-online.target` is also activated however.

If network-manager is used, the corresponding online-wait service is wanted by `network-online.target`. The network-manager service itself is started before `network.target`. Note that systemd-networkd works exactly like that. Because these daemons are ordered before `network.target`, the mentioned shutdown problem doesn't exist as you've explained. Also note that the systemd documentation mentions that `network.target` is only to be used for ordering services at shutdown.

So in my opinion these distributions are only using this "hack" because they haven't implemented a proper wait-for-online service for their networking setup scripts and have to solve shutdown, too.

If upstream or packages from those distros are distributing unit files using `network.target` for ordering at startup, this is clearly a bug and should be fixed. I know that lots of bundled unit files from upstream are wrong but haven't had a chance to look at the actual unit files from the mentioned distros for typical services.

Back to the topic of this PR: You clearly have a point here. We should fix the shutdown problem and your PR fixes this like in other distros because we currently have no way to wait for dhcpcd out of band. I think we should merge this PR and continue to ensure we only use `network-online.target` in services because we also support network-manager and systemd-networkd after all and eventually may move to networkd by default.
