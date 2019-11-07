From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Thu, 07 Nov 2019 16:40:54 +0000
Message-ID: <71689.c551161631@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-551161631
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did the [commit](https://github.com/NixOS/nixpkgs/commit/8fba05403ae6c34790179dc10fe048e67a40e243#diff-d546c0cc4fa5e6ccb4772cdeab3c38a8) I mentioned above add some changes that need to be made to the expression? Or does the expression just need to be changed so it says it supposed darwin?
> 
> I'm new to nixos but I'd like to try and get firefox working in darwin, just not 100% sure how.

When I mentioned
> In all-packages.nix firefox-devedition-bin is res.wrapFirefox firefox-devedition-bin-unwrapped and firefox-devedition-bin-unwrapped, which callPackage ../applications/networking/browsers/firefox-bin.
> So the expression is
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/default.nix

I meant that https://github.com/NixOS/nixpkgs/commit/8fba05403ae6c34790179dc10fe048e67a40e243 is operating on the source version of firefox, and that you're looking at the incorrect expression and it's 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/default.nix

From looking at
https://github.com/NixOS/nixpkgs/blob/2c09cfc097daef5b85d21fe906441b5702bb2101/pkgs/applications/networking/browsers/firefox-bin/default.nix#L60

I can tell it doesn't support darwin, and would need to be added.
