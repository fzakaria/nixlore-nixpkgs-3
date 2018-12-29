From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Sat, 29 Dec 2018 16:09:10 +0000
Message-ID: <53041.rc244499585@nixpkgs.nixlore.dev>
In-Reply-To: <53041.patch.b0f10d2d531e@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev> <53041.patch.b0f10d2d531e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#discussion_r244499585
X-GitHub-Login: infinisil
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

Do something like this instead:
```nix
let
  enable = cfg.governor != null;
  # ...
in {
  # ...
  config = mkIf enable {
    # ...
    ExecStart = "${cpupower}/bin/cpupower frequency-set --governor ${governor}"
    + optionalString (cfg.min != null) " frequency-set --min ${toString cfg.min}"
    + optionalString (cfg.max != null) " frequency-set --max ${toString cfg.max}";
  };
}
```
