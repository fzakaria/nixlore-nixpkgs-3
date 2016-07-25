From: "justinweiss" <justinweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Mon, 25 Jul 2016 18:39:58 +0000
Message-ID: <8849.c235044626@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235044626
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still kind of muddling through Nix, so I could be missing something, but it looks like there are still some problems. 

I had the same error after removing the assert and adding x86_64-darwin to the platforms -- as far as I can tell, it looks like the `pkgsi686Linux` forces the platform to be `i686-linux`. Changing that line to `pkgs` fails, because `cups` is a dependency (I'm guessing I'd have similar problems with alsa, etc.)

It looks like Wine on Darwin doesn't require too many dependencies anymore -- I wonder if disabling a bunch of the optional dependencies would get it working.
