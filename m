From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 14:52:02 +0000
Message-ID: <19895.c256371765@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256371765
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't _have_ to be bound by glibc's decisions though, which I think is what you're getting at in your 2nd paragraph:

> Alternately we could just bite the bullet and make a "standard nix libc interface" and declare that any libc implementation needs to provide that functionality (and ideally no more). It'll make me a bit sad, but if it's an explicit decision it's not the end of the world.

We could say that a libc should provide certain things, _excluding_ libiconv, and then hide the relevant symbols in glibc to make it compliant. I don't have a strong opinion on a large vs small standard libc, but it really does seem more sane to me than dealing with a complex chain of conditionals in each package that _might_ be bundled with glibc.
