From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Sat, 28 Jan 2023 11:27:01 +0000
Message-ID: <61974.c1407378529@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-1407378529
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really get the point of this.
> 
> If you have an output path on a system but not the accompanying derivation, you're likely managing that system remotely and in that case you have the nix expressions handy.
> 
> If you have the need to audit your systems, you should use the Nix expressions directly. The state of a system should always be a direct result of the Nix expressions, so looking at it should contain no more information than was available before which means there's no point looking at it other than to verify it's indeed the result of some Nix expressions.

This is assuming a very Nix expression driven world, but Nix store is a lower level primitive that can be used in more contexts than simply Nix expressions IMHO.

Moreover, not all tooling is going to understand how to derive this information from Nix expressions, having them as part of derivations is a neat way to make them understandable for "simple tooling" (scanners, compliance, etc.).

> Then also the patches are put into the `dev` output which you'll likely not actually have in a system closure as that's part of the build-time closure at best.
> 
> Next problem is a minor one but it's still smelly: The patches are now referenced by the dev output which means they become part of its closure. Build-time deps leaking into the output paths doesn't feel right.

Maybe, let's not have patches but SBOMs? Would that solve the smell?
