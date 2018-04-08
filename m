From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 13:27:22 +0000
Message-ID: <38586.rc179947719@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110286890@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110286890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179947719
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,195 @@
> [...]
> +        fi
> +        cp ${confFile} ${stateDir}/stubby.yml
> +        chown stubby:root ${stateDir}/stubby.yml
> +        chmod 644 ${stateDir}/stubby.yml
> +      '';
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.stubby}/bin/stubby -C ${stateDir}/stubby.yml";

From the man page it seems that `stateDir` is not even needed actually. Just using `${pkgs.stubby}/bin/stubby -C ${confFile}` should work too, without any of the directory set up commands.
