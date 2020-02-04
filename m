From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Tue, 04 Feb 2020 23:04:29 +0000
Message-ID: <78373.rc374974139@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370636791@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370636791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r374974139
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

Well, the naive approach blocks the build loop, as documented in https://nixos.org/nix/manual/#chap-post-build-hook-caveats .

In your case, you might want to have the executed hook to fork away as fast as possible.

However, I see that discussion as not really related to this PR - it doesn't yet introduce `DynamicUser`.
