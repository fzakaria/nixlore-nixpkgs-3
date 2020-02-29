From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 14:47:04 +0000
Message-ID: <81322.rc386032756@nixpkgs.nixlore.dev>
In-Reply-To: <81322.rc386002605@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev> <81322.rc386002605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#discussion_r386032756
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1273,6 +1273,11 @@ self: super: {
>    # Support recent versions of fast-logger.
>    spacecookie = doJailbreak super.spacecookie;
>  
> +  # 2020-02-28 this was broken and is needed by glirc -- Kiwi
> +  hookup = doJailbreak (super.hookup.override {
> +    network = self.network_3_0_1_1;
> +  });

@Kiwi We want you to actually file an issue on the upstream issue tracker so that you can link directly to it in this comment.

That way, when someone else comes along and wonders whether a new release of `hookup` has been made with this change, they can just visit the issue and see whether or not it is closed.  (If it is closed, and a new release of `hookup` has been made since then, then they can probably go ahead and remove the override.)
