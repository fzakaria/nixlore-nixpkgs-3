From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport cpufreq opts to 18.09
Date: Wed, 02 Jan 2019 10:34:53 +0000
Message-ID: <53187.rc244703227@nixpkgs.nixlore.dev>
In-Reply-To: <53187.rc244695903@nixpkgs.nixlore.dev>
References: <53187@nixpkgs.nixlore.dev> <53187.rc244695903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53187#discussion_r244703227
X-GitHub-Login: cdepillabout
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

@Mic92 The alias allow users on 18.09 to upgrade to the new module name (`powerManagement.cpufreq.governor`) which will be used in 19.03 by default.

I don't think there is a good reason *not* to add this alias.  I don't think adding an alias will break anyone's configuration?

Well, unless someone is already using the `powerManagment.cpufreq.governor` module name in one of their private configs?  Maybe we want to be extra careful and make sure not to break this?

Although thinking about this, this should be similar to adding adding new configuration options (like `powerManagement.cpufreq.max` and `powerManagement.cpufreq.min`).  I guess there isn't a huge difference between adding an alias and adding a new configuration option.

So I guess I am for adding the `powerManagement.cpufreq.governor` alias so that people can update their configurations while still using 18.09 in preparation for 19.03.
