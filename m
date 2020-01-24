From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 13:39:28 +0000
Message-ID: <78373.rc370637364@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370280057@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370280057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370637364
X-GitHub-Login: flokli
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

I don't really see many reasons for `buildkite-agent` to be available in `systemPackages` - I see it useful to be in `runtimePackages`, so build jobs can append steps to the currently running job, but that should be it…
