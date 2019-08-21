From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Wed, 21 Aug 2019 14:55:51 +0000
Message-ID: <57429.rc316232826@nixpkgs.nixlore.dev>
In-Reply-To: <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r316232826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -431,6 +435,16 @@ in
>          ";
>        };
>  
> +      enableReload = mkOption {
> +        default = false;

I thought everybody agreed to make this true by default?
