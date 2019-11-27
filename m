From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Wed, 27 Nov 2019 12:36:58 +0000
Message-ID: <71328.c559070155@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#issuecomment-559070155
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Now that you are raising that I come to question if we should perhaps modify the wireguard module to make use of this instead of it rolling it's own. That would be a much more consistent user experience.

It's a good point, but I feel that network namespaces are a pretty generic feature with more uses than just wireguard VPN's, so I would prefer to keep facilities for their creation separate from the wireguard module. @asymmetric you added the namespace support to the wireguard module, what do you think?

> we should think about ordering the systemd units accordingly

I currently have the namespace units set to `before = [ "network-pre.target" ]`, and the wireguard units are set to `after = [ "network-online.target" ]`. Looking at it again now, the current `before` condition seems excessive, and I think that `before = [ "network-online.target" ]` should be sufficient?

> by changing the wireguard module to make us of this PRs functionality we can even provide an example (and test?) of how to properly interact with it.

Very good point. I have added a commit to this PR updating the wireguard namespace tests to use this module for namespace creation.
