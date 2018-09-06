From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Thu, 06 Sep 2018 10:02:26 +0000
Message-ID: <45670.c419037902@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-419037902
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling the firewall shouldn't be required for the cluster to work.. But granted, some additional documentation on firewall-configuration could be helpful. I don't think the module should open ports automatically. Speaking of which, the kubernetes flannel module opens vxlan ports. I think we should consider removing that, and adding a release note about it. @srhb Do you agree?

I am sort of flip-flopping on this. On one hand it would be nice if the module just opened what it needs when it's unambiguous anyway. On the other hand I think silently opening ports is a bit risky. I think I am leaning towards opening them when things will not work without those ports.
