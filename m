From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Wed, 08 Nov 2017 15:32:17 +0000
Message-ID: <31358.rc149703236@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc149648792@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc149648792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r149703236
X-GitHub-Login: srhb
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

As far as I understand, neither the value of type str or path is copied directly to the store. The problem is that the secretsYml file *was*. Instead, that file (which is still copied to the store) is merely a template which we copy out substitute into at runtime from files whose path are specified here.
