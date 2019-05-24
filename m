From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 16:51:05 +0000
Message-ID: <57712.rc287439697@nixpkgs.nixlore.dev>
In-Reply-To: <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev> <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#discussion_r287439697
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
> @@ -0,0 +1,275 @@
> [...]
> +        config = mkOption {
> +          type = types.string;
> +          description = ''
> +            ALSA config for loopback device.
> +          '';
> +          # https://alsa.opensrc.org/Jack_and_Loopback_device_as_Alsa-to-Jack_bridge#id06
> +          default = ''
> +            pcm.loophw00 {

It also might make sense to put this in the config section so users can change it easily without losing all these defaults. The disadvantage of putting it in the config section is that it won't show up in the manual.
