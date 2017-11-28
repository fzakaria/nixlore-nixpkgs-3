From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Tue, 28 Nov 2017 09:00:41 +0000
Message-ID: <31358.rc153428472@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc149648792@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc149648792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r153428472
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -247,8 +247,7 @@ in {
>        };
>  
>        databasePassword = mkOption {
> -        type = types.str;
> -        default = "";
> +        type = types.path;

@srhb good work on making NixOS more secure! With regards to password options having type `path` see this comment by @domenkozar: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-344681430.
