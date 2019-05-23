From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Thu, 23 May 2019 20:12:15 +0000
Message-ID: <61923.rc287115335@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc286927588@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc286927588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r287115335
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -367,15 +375,17 @@ in
> [...]
>          home = cfg.stateDir;
> -        createHome = true;
>          useDefaultShell = true;
> +        group = "gitea";
>        };
>      };
>  
> +    users.groups.gitea = {};

Thanks for the feedback! Applied.
