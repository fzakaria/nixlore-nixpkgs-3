From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Thu, 01 Aug 2019 16:32:31 +0000
Message-ID: <59981.rc309789632@nixpkgs.nixlore.dev>
In-Reply-To: <59981.patch.75fe04ef94fa@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev> <59981.patch.75fe04ef94fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#discussion_r309789632
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,120 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment.RAILS_ENV = "production";
> +      environment.RAILS_CACHE = "${cfg.stateDir}/cache";
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        # User = cfg.user;
> +        # Group = cfg.group;

Maybe `DynamicUser` works here. How it is now the service is running as root.
