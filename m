From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idsk : init at unstable-2018-02-11
Date: Fri, 16 Feb 2018 21:09:22 +0000
Message-ID: <35045.c366358937@nixpkgs.nixlore.dev>
In-Reply-To: <35045@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045#issuecomment-366358937
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/manual/#sec-syntax

> - Use 2 spaces of indentation per indentation level in Nix expressions, 4 spaces in shell scripts.
> - Do not use tab characters, i.e. configure your editor to use soft tabs. For instance, use `(setq-default indent-tabs-mode nil)` in Emacs. Everybody has different tab settings so it’s asking for trouble.

I believe the -unstable naming convention is to make sure that in the presence of a stable and an unstable version of a package, nix-env will not automatically select the unstable one because it has a higher version number. See the [description](https://nixos.org/nix/manual/#description-1); this isn't a great behaviour IMO and nobody who knows the difference will prefer `nix-env -i` over `nix-env -iA` but hey, such is life. I also agree that if upstream has some sort of version number it should be included. I don't know the exact policies around this though.
