From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Sat, 15 Aug 2020 15:59:17 +0000
Message-ID: <87750.rc471007116@nixpkgs.nixlore.dev>
In-Reply-To: <87750.rc471003787@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.rc471003787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r471007116
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ubertooth.nix b/nixos/modules/hardware/ubertooth.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ubertoothPkg = pkgs.ubertooth.override {
> +    udevGroup = cfg.group;
> +  };
> +in {
> +  options.hardware.ubertooth = {
> +    enable = mkEnableOption "Enable the Ubertooth software and its udev rules.";
> +
> +    group = mkOption {

On the one hand this is probably true, however, I have tried to adapt to other hardware modules. Most modules are just specifying a fixed group (e.g. `acpilight`, `bladeRF`, `brillo`). However, some modules are making this group configurable, e.g., `nitrokey`.

Specifying a list of users would be a third way in which the use of different modules differs even more. So I wouldn't find it so appropriate. Should I just configure a fixed group then?
