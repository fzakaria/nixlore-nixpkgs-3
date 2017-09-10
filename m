From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silently ignored networking.nameservers setting
Date: Sun, 10 Sep 2017 15:56:46 +0000
Message-ID: <29202.c328351826@nixpkgs.nixlore.dev>
In-Reply-To: <29202@nixpkgs.nixlore.dev>
References: <29202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29202#issuecomment-328351826
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dove deeper and found a neater solution.

The hasLocalResolver variable in networking.nix is now set as:
> hasLocalResolver = **cfg.nameservers == [] && (** config.services.bind.enable || dnsmasqResolve **)**;

This lets the user specify the networking.nameserves attribute even when there is a bind or dnsmask service enabled.
