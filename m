From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata version bump and module permission fix
Date: Thu, 19 Oct 2017 23:56:15 +0000
Message-ID: <30550.rc145852176@nixpkgs.nixlore.dev>
In-Reply-To: <30550.rc145828236@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev> <30550.rc145828236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550#discussion_r145852176
X-GitHub-Login: cransom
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

I'd agree that `makeWrapper` would be better, but I ran into some issues because `/run/wrappers/bin/`  doesn't exist when this is evaluated and it fails to build.  I think sandboxing would also cause this to fail because it's out side of the store.

This is quickly becoming moot though. https://github.com/firehol/netdata/pull/2900 should be available in the next release and I can add `/run/wrappers/bin/` to the plugin directory list and it will do the right thing without all the wrapping.
