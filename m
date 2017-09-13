From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 16:11:58 +0000
Message-ID: <29295.rc138667112@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc138657211@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc138657211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138667112
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -49,6 +62,17 @@ in
>          '';
>        };
>  
> +      extraGitoliteRc = mkOption {
> +        type = types.str;

Well, I think it's possible for it to make sense. If anything, it can make implementation of the upcoming `enableGitAnnex` option a bit shorter. However, I can't think why **end users** would want to separate `services.gitolite` configuration into multiple modules.

Taking this in consideration, what would you advise? Should I change the type?
