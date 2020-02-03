From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Mon, 03 Feb 2020 16:19:30 +0000
Message-ID: <78373.rc374198303@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370636791@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370636791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r374198303
X-GitHub-Login: kirelagin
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

> using some post-build-hook on the global nix-daemon to sign and upload to a binary cache

Been there, tried that :(. Builds become horribly slow and the host becomes almost unusable as it is uploading _everything_, even your user environment after `nix-env -i` (and that’s slow too).
