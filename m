From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Sun, 21 May 2017 18:44:18 +0000
Message-ID: <25266.c302954872@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-302954872
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob 

Piwik is now up and running on my domain 👍 

A couple of notes on an otherwise flawless installation:

It seems like it's possible to use something like an alternate port instead of a subdomain when using something like nginx, as using a subdomain makes it necessary to update DNS config. This isn't bad at all (especially when the roundtrip is made either way), just something extra to note. 

At first I thought why not just use [vhost-options.nix](https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/services/web-servers/nginx/vhost-options.nix) as a submodule definition to allow for other mechanisms to access piwik, but implementing something like this generally looks like a lot of pain. Perhaps it's possible to merge a submodule obtained from cfg and merge it with the [relevant lines here](https://github.com/NixOS/nixpkgs/compare/master...florianjacob:piwik-package#diff-f8c1b8b576a6940611cf0574b73b4c0dR151). I'm not even sure this is a good idea, but it came to mind.

As it is now, though, a subdomain is perfectly fine.

~~I used mysqladmin to create the database and user as referenced in the docstring for the piwik enable option, but the nixos module for mysql does provides an interface for initial database config. I'll test this in the next couple of hours (not experienced at all with mysql) but I figured I'd give you an update anyway.~~ (See below for addendum)

Two thumbs up!  🎉
