From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 15:36:23 +0000
Message-ID: <29295.rc138657211@nixpkgs.nixlore.dev>
In-Reply-To: <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138657211
X-GitHub-Login: bjornfor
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

If it makes sense that extraGitoliteRc can be set in multiple modules, better change from types.str to types.lines so that multiple definitision can be merged.
