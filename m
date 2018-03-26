From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Mon, 26 Mar 2018 12:39:53 +0000
Message-ID: <30756.c376151501@nixpkgs.nixlore.dev>
In-Reply-To: <30756@nixpkgs.nixlore.dev>
References: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756#issuecomment-376151501
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli  I'm not sure whether it was deleted based only on this issue, but this one seems to be the exact same as https://github.com/NixOS/nixpkgs/issues/22947 , without the proposed (and working) solution. 

As for security, I don't know nearly enough about VPNs to have an objective opinion on the topic, but as a layman I think it poses no security threat just by simply being in the repository, if it doesn't get used (and even usage of it is disabled without further tinkering as the networking.firewall.autoLoadConntrackHelpers setting defaults to false).

Unfortunately I can't help with the maintainer and nixos test part..

Obviously I am biased on the topic, as reverting your commit at each update works for me, but it doesn't seem to be the optimal solution :D And I need pptp as my university currently offers VPN only through this protocol..
