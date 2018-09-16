From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 19:44:35 +0000
Message-ID: <43833.c421820617@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421820617
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other thing I'd be wary of in this `patchShebangs` change is that this notion of strictness seems weird: if `patchShebangs` doesn't patch a shebang that it would otherwise have patched if not for this rule, it should barf loudly. `patchShebangs` failures are super subtle and often end up working and doing the wrong thing way down the line at runtime. If something says `/usr/bin/env x` or `/bin/y` in many cases those will exist and just be the slightly wrong version.

So I'm not sure what this strict deps thing is but I'd rather it fail loudly if something fails a strictness check rather than quietly leaving the shebang alone, which is almost never what we want.
