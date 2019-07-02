From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/netdata: Add configDir option
Date: Tue, 02 Jul 2019 10:21:11 +0000
Message-ID: <50048.rc299411352@nixpkgs.nixlore.dev>
In-Reply-To: <50048.rc299349449@nixpkgs.nixlore.dev>
References: <50048@nixpkgs.nixlore.dev> <50048.rc299349449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50048#discussion_r299411352
X-GitHub-Login: ldesgoui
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

Oh, it's probably because I'm on NixOS 19.03, netdata is at version 1.11, apologies
