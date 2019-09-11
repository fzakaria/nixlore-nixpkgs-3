From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: Make ~/bin/ in $PATH optional
Date: Wed, 11 Sep 2019 09:24:43 +0000
Message-ID: <68483.rc323142388@nixpkgs.nixlore.dev>
In-Reply-To: <68483.patch.b6c97cadc2e8@nixpkgs.nixlore.dev>
References: <68483@nixpkgs.nixlore.dev> <68483.patch.b6c97cadc2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68483#discussion_r323142388
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -184,8 +192,10 @@ in
>  
>          ${cfg.extraInit}
>  
> -        # ~/bin if it exists overrides other bin directories.
> -        export PATH="$HOME/bin:$PATH"
> +        ${if cfg.homeBinInPath then ''

What you want to use here is `optionalString cfg.homeBinInPath` then you do not need the weird empty string in the else clause.
