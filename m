From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/netdata: Add configDir option
Date: Tue, 02 Jul 2019 09:30:55 +0000
Message-ID: <50048.rc299390516@nixpkgs.nixlore.dev>
In-Reply-To: <50048.rc299349449@nixpkgs.nixlore.dev>
References: <50048@nixpkgs.nixlore.dev> <50048.rc299349449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50048#discussion_r299390516
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -9,10 +9,21 @@ let
>      mkdir -p $out/libexec/netdata/plugins.d
>      ln -s /run/wrappers/bin/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
>    '';
> -
> +  configDirectory = pkgs.runCommand "netdata-config-d" {} ''
> +    mkdir -p $out
> +    cp -r ${pkgs.netdata}/etc/netdata/* $out

No, it's not. The health alarm configuration is not stored inside `conf.d` but next to it.
