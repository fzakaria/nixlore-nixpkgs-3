From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Mon, 27 Nov 2017 18:16:21 +0000
Message-ID: <32084.c347274423@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-347274423
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, while trying to patch `patchutils` it turns out that fixing the renames is a bit more involved, because the way `patchutils` does its [parsing](https://github.com/twaugh/patchutils/blob/3c70aa137ad8c4ea9085a73c0dbc1c6897b6ad45/src/filterdiff.c#L979-L1171) it's not very easy to do lookahead. Another obstacle is what @dezgeg mentioned with the changed hashes.

So what we practically need is just to turn the patch into a form that is deterministic in its results, which `patchutils` only does to a certain extent, for example it doesn't sort the file names.

Maybe it makes sense to implement what we need for `fetchpatch` ourselves and not use `patchutils`?
