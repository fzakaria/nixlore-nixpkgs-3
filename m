From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Sun, 30 Dec 2018 05:13:47 +0000
Message-ID: <53041.rc244524301@nixpkgs.nixlore.dev>
In-Reply-To: <53041.rc244499585@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev> <53041.rc244499585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#discussion_r244524301
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
> @@ -28,25 +49,37 @@ in
> [...]
> +        unitConfig.ConditionVirtualization = false;
> +        serviceConfig = {
> +          Type = "oneshot";
> +          RemainAfterExit = "yes";
> +          ExecStart =
> +            optional governorSet "${cpupower}/bin/cpupower frequency-set --governor ${cfg.governor}" ++
> +            optional maxSet "${cpupower}/bin/cpupower frequency-set --max ${toString cfg.max}" ++
> +            optional minSet "${cpupower}/bin/cpupower frequency-set --min ${toString cfg.min}";

@Infinisil Thanks for your fast review!

It looks like you are suggesting making the following three changes:

1. Use `optionalString` instead of having multiple `ExecStart`.
1. In the `enable = cfg.governor != null` line, it looks like you are suggesting to only enable the systemd service if the governor is set, and not depend on whether the whether or not `cfg.max` or `cfg.min` are set.
1. In the `enable = cfg.governor != null` line, it looks like you are suggesting to only enable the systemd service if the governor is set, and not check whether or not we are in a container.

I'm pretty sure you meant 1, but I'm not sure if you actually intended for me to change 2 and 3 as well.  In any case, let me respond to all three below:

1. Using `optionalString` is definitely a good idea!  I fixed this in commit 91fe342.
1. It is actually possible to set the max and min CPU frequency even if the governor is not set.  That is the reason the systemd service is enabled if ANY OF the max, min, or governor is set.  I think this should be kept as-is.
1. Currently, the cpufreq systemd service is only created if you are not running in a container.  This PR keeps this functionality.  I'm not sure what the right thing to do here is, so I just went with how it currently works.
