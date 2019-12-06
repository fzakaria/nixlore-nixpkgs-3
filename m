From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 12:01:06 +0000
Message-ID: <75047.rc354799970@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354614089@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354614089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354799970
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,102 @@
> [...]
> +      group = "trilium";
> +      home = cfg.dataDir;
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services = {
> +      trilium-server-setup = let 
> +        configIni = pkgs.writeText "trilium-config.ini" ''

That is the essence of my suggestion, yes.

I thought it would be nice to add some flexibility to the module. I didn't go through the full list of available options in upstream documentation, but I saw some options for serving over https which I assume would be of value to some people.

I've never used this application, or configured it, so if there really isn't anything of value that is a valid answer too.
