From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Fri, 06 Mar 2020 14:33:34 +0000
Message-ID: <78474.rc388935809@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r388935809
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-fan.nix b/nixos/modules/services/hardware/amdgpu-fan.nix
> @@ -0,0 +1,73 @@
> [...]
> +in
> +{
> +
> +  options.services.amdgpu-fan = {
> +    enable = mkEnableOption "Python daemon for controlling the fans on amdgpu cards";
> +
> +    speed_matrix = mkOption {
> +      type = types.lines;

A more appropriate type would be better, e.g. `uniq (listOf (listOf float))` (or are only `int`s possible?). Then you can set these with
```nix
{
  speedMatrix = [ [0 0] [40 30] [60 50] [80 100] ];
}
```

You'll have to write a small generator function for converting this to strings though.
