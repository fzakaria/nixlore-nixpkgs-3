From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: 2.0 -> 2.1
Date: Wed, 06 Feb 2019 00:31:59 +0000
Message-ID: <55249.rc254101616@nixpkgs.nixlore.dev>
In-Reply-To: <55249.rc254051694@nixpkgs.nixlore.dev>
References: <55249@nixpkgs.nixlore.dev> <55249.rc254051694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55249#discussion_r254101616
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -1,24 +1,30 @@
> [...]
> +  buildInputs = [ bashInteractive ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
>  
> -  installPhase = ''
> -    install -D fff "$out/bin/fff"
> -    install -D README.md "$out/share/doc/fff/README.md"
> -    install -D fff.1 "$out/share/man/man1/fff.1"

The new Makefile installs it.
