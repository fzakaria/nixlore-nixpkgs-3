From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Mon, 31 Jan 2022 14:29:23 +0000
Message-ID: <43266.c1025797310@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-1025797310
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, we may change the documentation without deprecating `packageOverrides`, what do you think?

I was helping a newcomer that used `pkgs.buildEnv` to install a set of packages at once. The method [documented here](https://github.com/NixOS/nixpkgs/blob/b6fa4975cf627604fd2f7ea7b1987f665f99a771/doc/using/configuration.chapter.md#L12) uses `packageOverrides` and not overlays. His package set didn't contain a package that he patched in an overlay but the the original one which was confusing for him.
The fact that a newcomer seems to be able to create an overlay but is guided to use `packageOverrides` seems wrong to me.

I guess the use of `packageOverrides` here (and in other parts of the documentation) is for historical reasons only, so I would be in favor of replacing it with overlays.
I can make a patch if no one objects.
