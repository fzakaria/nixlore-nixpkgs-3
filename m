From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: secrecy improvements: non-store, non-Nix provisioning of secrets
Date: Fri, 24 Nov 2017 18:30:18 +0000
Message-ID: <32009.rc153015898@nixpkgs.nixlore.dev>
In-Reply-To: <32009.rc153014311@nixpkgs.nixlore.dev>
References: <32009@nixpkgs.nixlore.dev> <32009.rc153014311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32009#discussion_r153015898
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -39,10 +31,12 @@ in
> [...]
> -      token = mkOption {
> -        type = types.str;
> +      tokenPath = mkOption {
> +        type = types.path;
>          description = ''
>            The token from your Buildkite "Agents" page.
> +
> +          A path to the token file.

Done.
