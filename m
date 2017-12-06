From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: optional NetworkManager dnsmasq integration
Date: Wed, 06 Dec 2017 01:18:19 +0000
Message-ID: <25337.c349497486@nixpkgs.nixlore.dev>
In-Reply-To: <25337@nixpkgs.nixlore.dev>
References: <25337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25337#issuecomment-349497486
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that the current configuration has this:

https://github.com/NixOS/nixpkgs/blob/af13b05dda7a598c51a81a81b92c36d27e599889/nixos/modules/services/networking/networkmanager.nix#L12-L16

This means `useDnsmasq` is a very different option compared to using config.services.resolved and config.services.unbound, which is done automatically based on whether those services are enabled or not?

In order to make this configuration more intuitive, is it a good idea to eventually move to integration of networkmanager with an existing dnsmasq service just like how it's automatically selecting on the basis of these other unbound and resolved services and then deprecate `useDnsmasq`?
