From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 11:10:41 +0000
Message-ID: <78373.rc370582690@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370280057@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370280057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370582690
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -184,20 +185,34 @@ in
> [...]
>        isSystemUser = true;
>      };
> -
> -    environment.systemPackages = [ cfg.package ];
> -
> -    systemd.services.buildkite-agent =
> +  });
> +  # TODO: specifying multiple different buildkite packages would conflict

Separate options seem useful for running different versions/patches of the buildkite agent, but I'm not sure what to do with the `systemPackages` in that case.
