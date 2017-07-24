From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Mon, 24 Jul 2017 07:30:10 +0000
Message-ID: <18995.c317341366@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-317341366
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not desirable to have nix-shell behave very different from a regular build.

The current behavior is just as wrong in a regular build as it is in a `nix-shell`. If any `-O` is passed explicitly, *it should not be clobbered*.

> Perhaps I can make the logic be: if passed -ON where N < 2, add the -O2; else leave the commands as is. Thoughts?

The only thing that needs to be done is to move the injected options *before*, rather than after, the user-supplied options, so that the user-supplied options will correctly override them. As has been discussed at length above, overriding -O2 with *lower* optimizations is an immensely important capability so as to generate debuggable binaries.
