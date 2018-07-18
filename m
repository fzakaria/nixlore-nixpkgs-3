From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Wed, 18 Jul 2018 08:12:48 +0000
Message-ID: <43559.c405848143@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405848143
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman,

> If we are going to pass `--extra-{include,lib}-dirs` for every c library, I agree.

we have to, really, because otherwise the generated packages won't work when used outside of the Nix builder.

@domenkozar,

> I'd prefer we either merge these or revert cross compilation fixes that got us here, to be able to build macos again.

I would prefer to revert the changes that broke Darwin support. We can move those patches into a topic branch and have it compiled by Hydra, IMHO, so that @angerman and @Ericson2314 and others can continue their work there and get it in shape for merging it into `master` with reasonable support by the NixOS infrastructure. We do want those improvements after all! But having Darwin support broken for several weeks on end is not a good idea and we have to do something about it.
