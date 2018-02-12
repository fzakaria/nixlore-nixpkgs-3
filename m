From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Mon, 12 Feb 2018 15:15:15 +0000
Message-ID: <2079.c364952530@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-364952530
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan @roosemberth 
I'll answer for @aszlig here, but he may correct me

This PR is blocked by https://github.com/NixOS/nixpkgs/pull/21403, without it being merged `nixos-assimilate` isn't much better than `nixos-infect`, `nixos-in-place` and co.

The `nixpart` PR itself is simply not finished. IMO it would be great to split `kickstart/blivet` part of it into separate PR and merge faster. It would then allow to kexec a running system into NixOS-in-RAM, do the partitioning (via kickstart) and install using normal way + some network initialization magic from `nixos-infect`. (https://nixos.wiki/wiki/Install_NixOS_on_a_Server_With_a_Different_Filesystem)
