From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] German Dictionary for Hunspell
Date: Thu, 01 Mar 2018 14:32:09 +0000
Message-ID: <36155.rc171575355@nixpkgs.nixlore.dev>
In-Reply-To: <36155.rc171563595@nixpkgs.nixlore.dev>
References: <36155@nixpkgs.nixlore.dev> <36155.rc171563595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36155#discussion_r171575355
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    #XXX: getline is already defined (name clash), so rename it
> +    #sed -i -e "s|getline|getlineXXX|g" correct.c
> +
> +    #XXX: strcmp is a macro, so importing it as function won't work
> +    #sed -i -e 's| *extern int\s*strcmp.*||' ijoin.c
> +
> +    #XXX: buildhash uses int to store pointers, which doesn't work on 64bit
> +    #sed -i -e 's|\s*int\s*strptr|intptr_t strptr|' -e 's|\s*int\s*x|intptr_t x|' buildhash.c

I removed them.
