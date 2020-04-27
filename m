From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Mon, 27 Apr 2020 10:35:40 +0000
Message-ID: <86105.rc415700522@nixpkgs.nixlore.dev>
In-Reply-To: <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev> <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#discussion_r415700522
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/librespot.nix b/nixos/modules/services/audio/librespot.nix
> @@ -0,0 +1,205 @@
> [...]
> +    environment.systemPackages = with pkgs; [ librespot ];
> +
> +    systemd.services.librespot = {
> +      description = "librespot";
> +      after    = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +      ExecStart = "${pkgs.librespot}/bin/librespot -n ${cfg.name} "

This would create one long line in `systemd` unit.
You could use [this approach](https://github.com/NixOS/nixpkgs/blob/c83cc9c364649560a7a0dafc610c09cf24e39408/nixos/modules/virtualisation/docker-containers.nix#L224) to create a more readable `systemd` units.
