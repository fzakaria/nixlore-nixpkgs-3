From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 03:56:43 +0000
Message-ID: <50891.r439622440@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#pullrequestreview-439622440
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for your pull request. While I personally don't use `djbdns` (most of my deployments are either using knot or nsd), I decided to do a more detailed review prompting your [comment on Discourse](https://discourse.nixos.org/t/nix-dns-a-nix-dsl-for-dns-zone-files/2466/7).

Since I wrote one of the other implementations of Nix DSLs mentioned on Discourse for DNS I'm biased, so I tried to not commented a whole lot on `lib/tinydns.nix` (plus others before me already did that). That said however, I don't think it's generic enough for this to be residing in `lib/`.

However - apart from the comments already made - the changes here are backwards-incompatible with the current module options with no changelog entry and no deprecation path.

Additionally the way you've implemented zone transfers is also *highly* subjective and opinionated, so I'd also leave that up to the user on deciding how to do zone transfers (if they're even needed *at* *all*, eg. if you're not deploying your DNS servers synchronously). Maybe even just allow to specify custom commands - but then again - this is already possible using `systemd.services.foo.preStart` &c.

So maybe @jerith666 (who did the initial implementation of the NixOS module and package), @flokli and @Mic92 can chime in here as well in order to have some more (possibly unbiased) input on this.
