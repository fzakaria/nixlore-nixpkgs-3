From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Mon, 31 Dec 2018 00:09:12 +0000
Message-ID: <53041.rc244548807@nixpkgs.nixlore.dev>
In-Reply-To: <53041.rc244541536@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev> <53041.rc244541536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#discussion_r244548807
X-GitHub-Login: cdepillabout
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

Another good suggestion.  This change has been made in commit 383fbfb.

I think this PR should be ready for a final review (and hopefully merging!).
