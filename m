From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 28 Jan 2019 17:05:44 +0000
Message-ID: <44086.rc251506961@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251001243@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251001243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251506961
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,194 @@
> [...]
> +          install -o ${cfg.user} -g $(id -gn ${cfg.user}) -m 777 -d "${cfg.consumptionDir}"
> +        fi
> +      '' + ''
> +        exec ${pkgs.libuuid}/bin/runuser -u "${cfg.user}" -- ${setupDB}
> +      '';
> +
> +      # Auto-migrate on first run or if the package has changed
> +      setupDB = pkgs.writeScript "setupDB" ''

Sorry, that was a misfire. Of course, `writeBash` is a better fit. Fixed: https://github.com/NixOS/nixpkgs/pull/44086/commits/c4209b00e36d3e84df108b237f26c46af50acad7
