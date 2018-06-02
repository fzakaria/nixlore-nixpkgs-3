From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sat, 02 Jun 2018 02:11:07 +0000
Message-ID: <41382.rc192545356@nixpkgs.nixlore.dev>
In-Reply-To: <41382.patch.9670e19837ed@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev> <41382.patch.9670e19837ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#discussion_r192545356
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
> @@ -1,19 +1,18 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  # don't use $T(E)MP which is set to the build directory
> -  configureFlags= [ "--enable-tmpdir=/tmp" ];
> +  # lregex.c:411:4: error: format not a string literal and no format arguments [-Werror=format-security]
> +  hardeningDisable = [ "format" ];

I don't know what the difference between this version and whatever they had in their (deco'd?) SVN repository is, but this one appears to not need the configure flag, although it does need the hardening flag.
