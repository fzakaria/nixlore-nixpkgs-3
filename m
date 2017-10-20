From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 2.1.13 -> 2.6.6
Date: Fri, 20 Oct 2017 17:21:34 +0000
Message-ID: <30614.rc146020864@nixpkgs.nixlore.dev>
In-Reply-To: <30614.patch.1d5e3a6156d1@nixpkgs.nixlore.dev>
References: <30614@nixpkgs.nixlore.dev> <30614.patch.1d5e3a6156d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30614#discussion_r146020864
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -20,6 +19,26 @@ in
>      services.buildkite-agent = {
>        enable = mkEnableOption "buildkite-agent";
>  
> +      package = mkOption {
> +        default = pkgs.buildkite-agent.bin;

`.bin` isn't needed.
