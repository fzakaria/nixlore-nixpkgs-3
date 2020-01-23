From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Thu, 23 Jan 2020 17:12:29 +0000
Message-ID: <78373.rc370247024@nixpkgs.nixlore.dev>
In-Reply-To: <78373.patch.e242eccb0b79@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.patch.e242eccb0b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370247024
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -29,12 +29,13 @@ let
> [...]
> -
> -{
> -  options = {
> -    services.buildkite-agent = {
> -      enable = mkEnableOption "buildkite-agent";
> +  buildkiteOptions = { name ? "", config, ... }: {
> +    options = {
> +      enable = mkOption {

Should the fact that it is declared assume that you want it enabled?
