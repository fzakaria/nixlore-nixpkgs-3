From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sun, 08 Dec 2019 13:36:13 +0000
Message-ID: <75047.rc355186796@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355184601@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355184601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355186796
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,151 @@
> [...]
> +  }
> +
> +  (lib.mkIf cfg.nginx.enable {
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts."${cfg.nginx.hostName}" = {
> +        locations."/".extraConfig = ''
> +          proxy_pass http://${cfg.host}:${toString cfg.port}/;

You can use both `proxyPass` and `extraConfig`, I didn't feel like there is a huge need to do this here as the extraConfig block is already quite huge by itself. Refactored it anyways.
