From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 04 Oct 2020 12:08:29 +0000
Message-ID: <84324.rc499239532@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r499239532
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,165 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to automatically open the specified ports in the firewall.
> +        '';
> +      };
> +
> +      openBroadcast = mkOption {

We have an official policy against opening firewall workout the explicit consent of the user, except for `ssh`. Even in the case that a service is useless without. You could either not provide a default value forcing the user to do so, or add a `warning` if the user hasn't set the value to `true`.
