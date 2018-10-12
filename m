From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 19:21:05 +0000
Message-ID: <48278.c429434065@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278#issuecomment-429434065
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started out trying to do this with `cc-wrapper`, but it was proving non-trivial while the typical usage with this target is pretty trivial.

We can leave this hard-to-use until someone writes a `cc-wrapper` solution if that's what people prefer.

ETA:

I should expand a bit. `cc-wrapper` has things like [these asserts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L65) that weren't obvious to me how to get around for this tool chain.
