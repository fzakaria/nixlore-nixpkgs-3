From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Fri, 27 Dec 2019 19:14:26 +0000
Message-ID: <75866.rc361728679@nixpkgs.nixlore.dev>
In-Reply-To: <75866.rc361327020@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.rc361327020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r361728679
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,26 @@
> [...]
> +  options = {
> +    hardware.spacenavd = {
> +      enable = mkEnableOption "spacenavd to support 3DConnexion devices";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.spacenavd = {

The file is not maintained by upstream though (see https://github.com/FreeSpacenav/spacenavd/blob/master/contrib/README). Also it is so small, that I don't see the benefit of patching it. Maybe if there are some relevant developments in the future that could be considered.
