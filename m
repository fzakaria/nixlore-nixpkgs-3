From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 11:11:21 +0000
Message-ID: <78373.rc370582959@nixpkgs.nixlore.dev>
In-Reply-To: <78373.rc370247024@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.rc370247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370582959
X-GitHub-Login: yorickvP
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

Yes. Would be weird if you declared an agent and then you have to explicitly enable it.
