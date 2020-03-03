From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS/auto-upgrade: Add optional randomized delay
Date: Tue, 03 Mar 2020 22:39:20 +0000
Message-ID: <81214.rc387337881@nixpkgs.nixlore.dev>
In-Reply-To: <81214.patch.9d3aa711fe64@nixpkgs.nixlore.dev>
References: <81214@nixpkgs.nixlore.dev> <81214.patch.9d3aa711fe64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81214#discussion_r387337881
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -63,6 +63,17 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +      randomizedDelaySec = mkOption {
> +        default = "0";
> +        type = types.str;
> +        example = "45min";
> +        description = ''
> +          Add a randomized delay to wait before automatically upgrading.
> +          The delay will be between zero and this value.
> +          This value must be a valid systemd timespan.

Could you reference the systemd.time manual as done in the `dates` option description?
