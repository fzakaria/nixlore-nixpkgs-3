From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Wed, 01 Jul 2020 21:51:42 +0000
Message-ID: <50891.c652664394@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-652664394
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe @jerith666 (who did the initial implementation of the NixOS module and package) ... can chime in here as well in order to have some more (possibly unbiased) input on this.

Thanks for tagging me, I hadn't seen this yet.

I'm generally in favor of having a nix DSL for specifying DNS information.  I think it'd be best if that DSL were server-agnostic, and let each server (nsd, tinydns, etc.) implement a translation layer to output its particular config file format.

I don't think I'm qualified to comment on much else here.  My use case for tinydns is super simple, I just use it for SOA, NS, and A records for machines on my local network.  I'm confident I could adapt to whatever others agree on!  :)
