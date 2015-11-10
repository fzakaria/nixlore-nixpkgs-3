From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS and changing nameservers in configuration.nix
Date: Tue, 10 Nov 2015 12:14:51 +0000
Message-ID: <6830.c155405033@nixpkgs.nixlore.dev>
In-Reply-To: <6830@nixpkgs.nixlore.dev>
References: <6830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6830#issuecomment-155405033
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra is there currently a way to "jump in" ahead of binary cache resolution to change a setting like this?

I'm thinking of this kind of scenario:
1. User changes basic networking settings like nameservers or defaultGateway, while also specifying a custom binary cache or channel setting. The binary cache and/or channel are only accessible/resolvable once the networking settings apply.
2. User runs `nixos-rebuild switch`
3. User expects sensible things to happen.

My understanding is that right now the user would need to do the above in two stages, first changing the basic networking settings and then making changes that rely on those changes. Is that correct?

Edit: we spoke at NixCon and apparently there's precedent in `nixos-rebuild` for doing a one-off evaluation for a special purpose like this, so we should do that.
