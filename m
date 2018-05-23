From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Wed, 23 May 2018 21:30:40 +0000
Message-ID: <41000.c391502909@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-391502909
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A small sidenote: builtins.fetchurl is not executed in parallel while import <nix/fetchurl.nix> is. It works quite nicely for the few times I was able to use it.

I think that's been changed in Nix 2.0. Now builtins.fetchurl & fetchurlBoot should be identical.

> What would make this more accessible is to configure all of this by default. Set NIX_CURL_FLAGS by default to --netrc-file /etc/nix/netrc and also set sandbox-paths by default to /etc/nix/netrc. Does that sound like a viable path to take for now?

Yes that seems like a good idea as a stopgap solution.

I think the main concern with using builtins.fetchurl is compatibility with pre 2.0 Nix. We can probably just keep the old fetchurl* stuff but default to builtins.fetchurl if it is available. There may still also be some features missing from builtins.fetchurl (mirror support?)
