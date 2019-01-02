From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport cpufreq opts to 18.09
Date: Wed, 02 Jan 2019 10:00:41 +0000
Message-ID: <53187.rc244695903@nixpkgs.nixlore.dev>
In-Reply-To: <53187.patch.0232f5cb2d62@nixpkgs.nixlore.dev>
References: <53187@nixpkgs.nixlore.dev> <53187.patch.0232f5cb2d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53187#discussion_r244695903
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
> @@ -4,22 +4,43 @@ with lib;
> [...]
>  {
>    ###### interface
>  
> -  options = {
> +  options.powerManagement.cpufreq = {
>  
> -    powerManagement.cpuFreqGovernor = mkOption {
> +    governor = mkOption {

I don't think we should break the configuration within a release also it has an alias without a good reason.
