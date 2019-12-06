From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 00:26:00 +0000
Message-ID: <75047.rc354615044@nixpkgs.nixlore.dev>
In-Reply-To: <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354615044
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,102 @@
> [...]
> +      };
> +
> +      trilium-server = {
> +          wantedBy = [ "multi-user.target" ];
> +          wants = [ "trillium-server-setup.service" ];
> +          after = [ "trillium-server-setup.service" ];
> +          script = ''
> +            export TRILIUM_DATA_DIR="${cfg.dataDir}"

`Environment.TRILLIUM_DATA_DIR = cfg.dataDir;`
