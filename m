From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: fix permissions for apps.plugin
Date: Tue, 02 Jan 2018 17:34:45 +0000
Message-ID: <33331.rc159274732@nixpkgs.nixlore.dev>
In-Reply-To: <33331.rc159268248@nixpkgs.nixlore.dev>
References: <33331@nixpkgs.nixlore.dev> <33331.rc159268248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33331#discussion_r159274732
X-GitHub-Login: cransom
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

Plugins for netdata must end with `.plugin` so the likely hood of conflicting with other apps in `wrappers` would be quite low.  

If that's not enough guarantee, the configuration can be called out specifically to only enable the bundled plugins but version bumps for new features in netdata would require config updates from either the user or maintainer here which would cause some churn. 

I think that netdata requiring a `.plugin` extension is enough to keep accidents from happening.
