From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Sat, 15 Aug 2020 15:34:48 +0000
Message-ID: <87750.rc471003787@nixpkgs.nixlore.dev>
In-Reply-To: <87750.patch.dc0552b0b7b3@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.patch.dc0552b0b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r471003787
X-GitHub-Login: mweinelt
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

I'm not sure the group option provides much value, when users need to add themselves to the group manually anyway, which in turn would also create the group.

`users.groups.ubertooth.members = [ "me" ];`

A better option would IMO be one to specify users that will be added to the ubertooth group.
