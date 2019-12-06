From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 11:53:07 +0000
Message-ID: <75047.rc354797233@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354614089@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354614089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354797233
X-GitHub-Login: kampka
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

Looking at the RFC, there seems to be a lot of boilerplate still missing.
I am reading your comment as "Add a nested settings sub-option that can later be changed to use types.settings.ini / genINI without breaking compatibility." Did I get that right?
