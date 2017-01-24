From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Tue, 24 Jan 2017 11:44:00 +0000
Message-ID: <22054.rc97528600@nixpkgs.nixlore.dev>
In-Reply-To: <22054.rc97454169@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.rc97454169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r97528600
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
> @@ -0,0 +1,71 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable Trezor bridge daemon, for use with Trezor hardware bitcoin wallets.
> +        '';
> +      };
> +
> +      user = mkOption {

To my mind, adding options "just because" is not real flexibility, but rather expands the configuration state space to no benefit. Absent a plausible use case for running a daemon under a different user, please re-consider whether it needs to be possible to do so. This holds doubly true for daemons that can work with dynamic uids, as down the line we can rely on systemd to do that for us, obviating the need to declare daemon users up-front for those services.
