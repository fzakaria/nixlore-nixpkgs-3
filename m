From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: fix permissions for apps.plugin
Date: Tue, 02 Jan 2018 17:01:18 +0000
Message-ID: <33331.rc159268248@nixpkgs.nixlore.dev>
In-Reply-To: <33331.patch.f3cba4f6bb61@nixpkgs.nixlore.dev>
References: <33331@nixpkgs.nixlore.dev> <33331.patch.f3cba4f6bb61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33331#discussion_r159268248
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -4,19 +4,20 @@ with lib;
>  
>  let
>    cfg = config.services.netdata;
> -
> -  configFile = pkgs.writeText "netdata.conf" cfg.configText;
> +  localConfig = {
> +    global = {
> +      "plugins directory" =  "/run/wrappers/bin ${pkgs.netdata}/libexec/netdata/plugins.d";

Could including `wrappers` directory lead to executable being misclassified as netdata plugins and executed?
