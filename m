From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Sun, 30 Dec 2018 17:53:38 +0000
Message-ID: <53041.rc244541536@nixpkgs.nixlore.dev>
In-Reply-To: <53041.patch.b0f10d2d531e@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev> <53041.patch.b0f10d2d531e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#discussion_r244541536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
> @@ -4,22 +4,43 @@ with lib;
> [...]
> +      default = null;
> +      example = 2200000;
> +      description = ''
> +        The maximum frequency the CPU will use.  Defaults to the maximum possible.
> +      '';
> +    };
> +
> +    powerManagement.cpufreq.min = mkOption {

One minor suggestion:

```nix
{
  options.powerManagement.cpufreq = {
    governor = mkOption ...;
    min = mkOption ...;
    max = mkOption ...;
  };
  # ...
}
```
