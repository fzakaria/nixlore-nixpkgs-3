From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modules/hyperv-guest: improvements
Date: Wed, 01 Apr 2020 08:34:55 +0000
Message-ID: <83928.rc401445360@nixpkgs.nixlore.dev>
In-Reply-To: <83928.rc401431584@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev> <83928.rc401431584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928#discussion_r401445360
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -22,6 +22,18 @@ in {
> [...]
> +
> +      enchanchedSessionMode = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable enchanched session mode.";
> +      };
> +
> +      x11 = mkOption {

Cannot use `mkEnableOption`, since the option is disabled by default.
