From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 12:23:04 +0000
Message-ID: <75047.rc354807953@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354614089@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354614089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354807953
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

If the only other options are related to web then I agree a reverse proxy seems like a good idea. Any interest in adding that option to this PR? Can always add at a later date if not.

:+1:
