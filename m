From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Tue, 11 Oct 2016 21:12:56 +0000
Message-ID: <19457.rc82890284@nixpkgs.nixlore.dev>
In-Reply-To: <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r82890284
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,54 +1,85 @@
> [...]
>    # Disable problematic networking tests
>    patches = [ ./disable-tests.patch ];
>  
>    preBuild = ''
>      # Fix tests
>      substituteInPlace packages/process/_test.pony \
> -        --replace "/bin/cat" "${coreutils}/bin/cat"
> +        --replace "/bin" "${coreutils}/bin"

this looks a little fragile
