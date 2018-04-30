From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] all-packages: move aliases to aliases.nix
Date: Mon, 30 Apr 2018 19:25:18 +0000
Message-ID: <39686.rc185084073@nixpkgs.nixlore.dev>
In-Reply-To: <39686.rc185018738@nixpkgs.nixlore.dev>
References: <39686@nixpkgs.nixlore.dev> <39686.rc185018738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39686#discussion_r185084073
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -97,7 +97,8 @@ let
>        res self;
>      in res;
>  
> -  aliases = self: super: import ./aliases.nix super;
> +  aliases = self: super: if config.skipAliases or false then {}

Yes, we could even put a warning in aliases as well. It would probably be too annoying right now though- aliases are still used extensively in Nixpkgs.
