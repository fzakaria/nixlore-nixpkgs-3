From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 16:32:50 +0000
Message-ID: <25304.c298368381@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298368381
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I guess it did go up a bit. The real question to me is what we're optimizing for. I'd obviously prefer what I'd call "developer efficiency", but I'm not the one paying for or maintaining Hydra hardware. At the same time, losing a few seconds (or <100MB of RAM) with each full-nixpkgs hydra evaluation when builds take hours or even days still seems pretty small.

I do realize that the evaluation time matters every time we do `nix-env` or `nix-shell` for users too, but even there it feels like it's small compared to downloading packages from the binary cache and tiny compared to building them.

Anyway, I can't really make the call and it's a trade-off like everything, but if I were running the project, I'd probably leave this turned on by default and accept slightly slower Hydra eval times.
