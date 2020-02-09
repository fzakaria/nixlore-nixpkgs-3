From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sun, 09 Feb 2020 13:32:13 +0000
Message-ID: <79532.c583845745@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583845745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether flushing the configuration and bringing down the interface before stage2 is the correct default, but I don't feel qualified to judge one way or the other.

At least without predictive naming in the initrd when you didn't flush and down the interface the unpredictive name would persist into the running system, because you can't rename interfaces while they're up.

The only issue I can imagine right now is that flushing the interfaces too early will leave clients connected via SSH stuck because their session wasn't terminated before the network went down. So maybe stop dropbear first if its up?

I'm currently unable to give this a spin, so this is the only feedback I can give right now.
