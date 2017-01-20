From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: init module
Date: Fri, 20 Jan 2017 20:26:51 +0000
Message-ID: <19363.rc97149596@nixpkgs.nixlore.dev>
In-Reply-To: <19363.patch.67c451206005@nixpkgs.nixlore.dev>
References: <19363@nixpkgs.nixlore.dev> <19363.patch.67c451206005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363#discussion_r97149596
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -0,0 +1,211 @@
> [...]
> +        type = types.str;
> +        default = "Gogs: Go Git Service";
> +        description = "Application name.";
> +      };
> +
> +      repositoryRoot = mkOption {
> +        type = types.str;
> +        default = "${cfg.stateDir}/repositories";

running without any options the service fails because this doesn't exist
