From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 01:04:33 +0000
Message-ID: <66499.c520276796@nixpkgs.nixlore.dev>
In-Reply-To: <66499@nixpkgs.nixlore.dev>
References: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520276796
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some info from @Infinisil:

> Not sure, but curl is a bit special in that a modified version is used for `pkgs.fetchurl`
> https://github.com/NixOS/nixpkgs/blob/ac2eb3151df879602c58280d09e9c205fcff8534/pkgs/top-level/all-packages.nix#L278
> There `buildPackages.curl` is used with `gssSupport` overwritten

I confirmed:

> that place certainly seems to be very involved in the problem, if I set `gssSupport = false;` then it's false in my build

So indeed that place just overrides my `.override` but not my `overrideAttrs`.

How can I make my `.override` take precedence?
