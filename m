From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sun, 08 Dec 2019 13:58:28 +0000
Message-ID: <75047.rc355188289@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355184312@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355184312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355188289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,151 @@
> [...]
> +    systemd.services = {
> +      trilium-server = {
> +          wantedBy = [ "multi-user.target" ];
> +          script = ''
> +            exec ${pkgs.trilium-server}/bin/trilium-server
> +          '';
> +          serviceConfig = {
> +            Environment = [ "TRILIUM_DATA_DIR=${cfg.dataDir}" ];

I find my brain often jumbles `systemd` names with NixOS option names. Sorry for the confusion.
