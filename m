From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Mon, 06 May 2019 10:17:49 +0000
Message-ID: <53043.c489572535@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-489572535
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe have a `configureNetworking` option that defaults to `false`?  That way, it's untouched by default, but if you're just doing the simple case of enabling a Wireguard server, you can set one option and it opens the right `listenPort` (if given), sets `checkReversePath = false`, etc. etc.? If we wanted to get really fancy, we could also create a systemd unit that waits for the Wireguard interface to come up, dynamically looks up the listening port (for cases where you don't specify one), and then inserts a firewall rule?

I dunno; no strong opinions here, but I think it's worth optimizing for the easy case here; most people that set up a Wireguard server will need to set the rpfilter/port networking options anyway.

Other thoughts:
- `mkDefault` for `checkReversePath` in this module?
- `assertions` to ensure that it's set in the cases where we know that it's needed?
