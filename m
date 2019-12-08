From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sun, 08 Dec 2019 13:00:49 +0000
Message-ID: <75047.rc355184601@nixpkgs.nixlore.dev>
In-Reply-To: <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.patch.9f97485399e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355184601
X-GitHub-Login: aanderse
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

Having never used `nginx` or the module: can you use `locations<name>.proxyPass` here in addition to `extraConfig`? Don't consider this a change request, but informational for me because I'm working on a PR were I need to better understand the `nginx` module.
