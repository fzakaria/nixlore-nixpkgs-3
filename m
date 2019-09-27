From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] do-agent: init at 3.5.6
Date: Fri, 27 Sep 2019 11:40:26 +0000
Message-ID: <69186.rc329031486@nixpkgs.nixlore.dev>
In-Reply-To: <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev> <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186#discussion_r329031486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/do-agent.nix b/nixos/modules/services/monitoring/do-agent.nix
> @@ -0,0 +1,53 @@
> [...]
> +        ProtectHome = "yes";
> +        NoNewPrivileges = "yes";
> +      };
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == "do-agent") (singleton
> +      { name = "do-agent";
> +        group = cfg.group;

If `DynamicUser` doesn't work (but I really think it should, might need some extra permissions though), then you should set `isSystemUser = true`. See NixOS/rfcs#52 too
