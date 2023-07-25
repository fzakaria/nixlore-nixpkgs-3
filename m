From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Tue, 25 Jul 2023 23:44:07 +0000
Message-ID: <60804.rc1274219441@nixpkgs.nixlore.dev>
In-Reply-To: <60804.rc1088854916@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev> <60804.rc1088854916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#discussion_r1274219441
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,59 @@ in
> [...]
> +    services.actkbd = mkIf config.programs.light.brightnessKeys.enable {
> +      enable = true;
> +      bindings = let
> +        light = "${pkgs.light}/bin/light";
> +        step = toString config.programs.light.brightnessKeys.step;
> +      in [
> +        {
> +          keys = [ 224 ];

`sound.mediaKeys` doesn't offer options for that either, and I haven't found any issue or PR complaining about it. I guess the large majority of users just stick to the default keys (here, KEY_BRIGHTNESSDOWN and KEY_BRIGHTNESSUP), so I guess it would be of very little benefit to make them configurable.

I would rather see this PR finally merged, and maybe one day implement that in a separate one.
