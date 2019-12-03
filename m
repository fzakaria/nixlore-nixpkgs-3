From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 03 Dec 2019 09:58:42 +0000
Message-ID: <71328.c561091214@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#issuecomment-561091214
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


 >>   Now that you are raising that I come to question if we should perhaps modify the wireguard module to make use of this instead of it rolling it's own. That would be a much more consistent user experience.

> It's a good point, but I feel that network namespaces are a pretty generic feature with more uses than just wireguard VPN's, so I would prefer to keep facilities for their creation separate from the wireguard module. @asymmetric you added the namespace support to the wireguard module, what do you think?

I'm not sure I know what we're talking about. The Wireguard module doesn't create namespaces, and the feature I've added only expects them to already exist, so this change seems pretty orthogonal.

If you mean in the Wiregurad namespaces tests, then sure, I think it's good to use the new attirube there.

I think this is a good interim solution until networkd has native support for namespace creation.
