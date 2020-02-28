From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.2.0 -> 1.3.0
Date: Fri, 28 Feb 2020 15:16:25 +0000
Message-ID: <81226.c592557925@nixpkgs.nixlore.dev>
In-Reply-To: <81226@nixpkgs.nixlore.dev>
References: <81226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81226#issuecomment-592557925
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately, though, tldr --update still doesn't seem to work for me. Am I alone here?
> 
> Could you build tealdeer with `--features logging` and then run with `RUST_LOG=debug`?

In trying to do so, I realized I must've mis-tested this :dizzy_face: 

`nix-env -f nixpkgs -iA tealdeer` from inside the `nixpkgs-review` shell and `tldr --update` (from my normal system env) seems to work fine, now.

On another note, any idea if there's a reason we don't ship crates with logging features by default?
I'd imagine it might be partly due to common feature flag names differing between crates, but :man_shrugging:
