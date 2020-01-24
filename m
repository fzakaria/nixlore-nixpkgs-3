From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 17:35:59 +0000
Message-ID: <78373.rc370755284@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370636791@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370636791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370755284
X-GitHub-Login: flokli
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

Well, I'd recommend using some post-build-hook on the global nix-daemon to sign and upload to a binary cache, but hmm… I can understand you can't change this that quick.

Still, what about defaulting to use `DynamicUser=true`, and `StateDirectory=buidlkite-agent-${name}`, and only use a system-wide user if both a `user` attribute and that `dataDir` attribute is set?
