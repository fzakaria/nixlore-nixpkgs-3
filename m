From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Wed, 29 Apr 2020 00:55:24 +0000
Message-ID: <81366.c620930904@nixpkgs.nixlore.dev>
In-Reply-To: <81366@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#issuecomment-620930904
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   @peterhoeg I think this is worth caring for. It's better if the program
>   works out-of-the-box, without requiring to specify this kind of
>   parameters.

But it does though. If you use the module it will log to stdout. Many of the services we expose on nixos do not run when invoked *manually* but require the nixos module to set up the proper environment.

>   At the very least, I firmly disagree with the way the logging behaviour is
>   tuned by the nixpkgs package right now.

I'm with you 100% on this. It's ugly AF and your way is much better.


In principle, there is nothing wrong with deviating from upstream if the deviation makes more sense. And I am also in agreement with you on this - writing to the binary path is not the way to do it.

If you want to maintain the deviation that's not a problem while we wait for upstream to (maybe) fix things. If not, it's better just to stick to upstream and work around what we need to in the module as that will be the entry point for the vast majority of users.

But inlining the patch is not right - it should be separated out.
