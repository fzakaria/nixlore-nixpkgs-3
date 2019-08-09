From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 10:40:41 +0000
Message-ID: <66346.rc312424047@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312352010@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312352010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312424047
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -41,7 +41,7 @@ in
>      };
>  
>      services.radicale.config = mkOption {
> -      type = types.string;
> +      type = types.str;

I thought about that, but concatenation doesn't have that great behavior for ini-like files (which radicale uses)
