From: "dlukes" <dlukes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Fri, 20 Nov 2015 21:33:53 +0000
Message-ID: <10597.c158530615@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-158530615
X-GitHub-Login: dlukes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I think this should be supported. That is inconvenient. Whenever I want to use packages such as bash, I do not need to nix-shell -p bash.

+1 Another user here who found this behavior unexpected :) But then I'm very new to NixOS, so it's not surprising that my expectations are somewhat "traditional".

I (think I) understand the reasons not to modify `$PYTHONPATH`, but why does then perl use this exact solution? (Modulo `$PERL5LIB` instead of `$PYTHONPATH`, of course.)

On a vanilla instance of zsh under NixOS, `$PERL5LIB` is set to `/home/dvl/.nix-profile/lib/perl5/site_perl:/nix/var/nix/profiles/default/lib/perl5/site_perl:/run/current-system/sw/lib/perl5/site_perl`.

(I realize fully well it's problematic -- I'm redefining `$PERL5LIB` in my own zsh init files, so it took me a while to figure out I must be careful not to clobber the previous value set system-wide. Then I thought, yay, python probably works the same -- only to end up here :) )

As an aside, isn't there perhaps a configuration option when compiling python/perl that sets the path to search for libs? I'm pretty sure [there is one for perl](http://stackoverflow.com/a/2526809), python probably has something similar... Wouldn't that be a clean way to do this?
