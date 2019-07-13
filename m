From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 12:55:22 +0000
Message-ID: <64703.rc303204442@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303204442
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
> @@ -0,0 +1,88 @@
> [...]
> +        ExecReload="${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        User = "chronograf";
> +        Group = "chronograf";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = [{

It might be cleaner to use the following:
```
users.users.chronograph = {
  description = "chronograph daemon user";
  group = "chronograph";
};
```
