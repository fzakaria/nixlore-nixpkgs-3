From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_ENFORCE_PURITY breaks `ekam` in hard to diagnose ways
Date: Sun, 28 Feb 2016 15:44:59 +0000
Message-ID: <13532.c189893067@nixpkgs.nixlore.dev>
In-Reply-To: <13532@nixpkgs.nixlore.dev>
References: <13532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13532#issuecomment-189893067
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setting NIX_ENFORCE_PURITY="0" in my derivation did nothing, I had to override the preHook. This doesn't seem like it needs to be special (but maybe there's a good reason for it?)

In any case, "0" is a wrong value. For checking "booleans" in bash we use `test -n` and `test -z`, so "0" would mean true, as only empty or unset value is considered false. (EDIT: horrible sentence structure.)

That doesn't change the fact that we might allow configuring this more easily, e.g. only set `$NIX_ENFORCE_PURITY` if it's unset. Then just putting `NIX_ENFORCE_PURITY = false;` into `mkDerivation` would override it.

> Would it be OK to allow include paths outside the nix store, as long as they don't exist at build time?

I don't think we should make the heuristic even wilder than it is now. Better override such things for `ekam` specifically.
