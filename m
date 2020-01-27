From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Mon, 27 Jan 2020 23:53:08 +0000
Message-ID: <78628.rc371547310@nixpkgs.nixlore.dev>
In-Reply-To: <78628.patch.02bf0557c0a9@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev> <78628.patch.02bf0557c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#discussion_r371547310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -93,73 +126,20 @@ in {
> [...]
> +      wants = [ "kres-cache-gc.service" ]
> +        ++ map (i: "kresd@${toString i}.service") (range 1 cfg.instances);
>      };
> +    systemd.services."kresd@".serviceConfig.ExecStart = "${package}/bin/kresd --noninteractive "
> +      + "-c ${package}/lib/knot-resolver/distro-preconfig.lua -c ${configFile}";
> +
> +    # TODO: try somehow utilizing ${package}/lib/tmpfiles.d/*
> +    systemd.tmpfiles.rules = [

Right now you can do https://github.com/NixOS/nixpkgs/pull/78426/files instead to use it directly.
