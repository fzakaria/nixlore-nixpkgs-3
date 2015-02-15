From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 13:42:34 +0000
Message-ID: <6342.c74417874@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74417874
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some more findings:
> 
> Homepage is http://microscheme.org/, not the gihub page.

I'm sorry, I preferred the direct access to github rather than a page referencing github as first page and the old one as second.
I'll fix.

> How useable is microscheme without avr-gcc and avrdude? I guess at least avr-gcc is a needed at all times, right? If so, microscheme should be wrapped to include avr-gcc in PATH. (grep for wrapProgram in nixpkgs to see examples).

It's not usable, they ask to install them along.

I believe in iterative steps.

First, to have something that we did not before.

``` sh
nix-env -i microscheme avr-gcc avrdude
```

Then improve to have microscheme and the needed deps.

``` sh
nix-env -i microscheme
```

Thanks for the pointer to `wrapProgram`.
I will need some time.

> Bonus: send small patch to upstream microscheme developer(s) to improve the "make install" target:
> - don't use sudo (they even say in the README to install with "sudo make install", so there is definitely no need for sudo inside the makefile)
> - don't hardcode install to /usr/local/bin; install to PREFIX instead (which can default to /usr/local/bin)
> - install examples (right now one has to clone the repo anyway to fully test microscheme, so the nix package isn't a "complete" solution yet)

Sure, I'll see what I can do.

Thanks.

Cheers,
