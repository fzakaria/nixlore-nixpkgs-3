From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 15:44:51 +0000
Message-ID: <78373.rc370701189@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370636791@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370636791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370701189
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -44,7 +45,7 @@ in
>        };
>  
>        dataDir = mkOption {
> -        default = "/var/lib/buildkite-agent";
> +        default = "/var/lib/buildkite-agent-${name}";
>          description = "The workdir for the agent";
>          type = types.str;
>        };

Our approach to CD is arguably horrible by abusing this.
