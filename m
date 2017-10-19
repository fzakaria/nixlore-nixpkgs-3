From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata version bump and module permission fix
Date: Thu, 19 Oct 2017 21:24:26 +0000
Message-ID: <30550.rc145828236@nixpkgs.nixlore.dev>
In-Reply-To: <30550.patch.4db7845db163@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev> <30550.patch.4db7845db163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550#discussion_r145828236
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -4,19 +4,34 @@ with lib;
> [...]
> +    buildInputs = [ pkgs.netdata ];
> +    builder = pkgs.writeText "builder.sh" ''
> +      source $stdenv/setup
> +      mkdir -p $out/libexec/netdata/plugins.d
> +      echo '#!${pkgs.bash}/bin/bash
> +      exec /run/wrappers/bin/apps.plugin $@
> +      ' >$out/libexec/netdata/plugins.d/apps.plugin
> +      chmod 755 $out/libexec/netdata/plugins.d/apps.plugin

using `makeWrapper` for this would make it a lot nicer
