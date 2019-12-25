From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 25 Dec 2019 16:48:44 +0000
Message-ID: <75866.rc361327020@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r361327020
X-GitHub-Login: jtojnar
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

Could we use the upstream file and only patch the things that need changing? https://github.com/FreeSpacenav/spacenavd/blob/master/contrib/systemd/spacenavd.service
