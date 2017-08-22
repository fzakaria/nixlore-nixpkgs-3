From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Tue, 22 Aug 2017 18:46:40 +0000
Message-ID: <28476.rc134569189@nixpkgs.nixlore.dev>
In-Reply-To: <28476.patch.3ba09a8e2c4e@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.patch.3ba09a8e2c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134569189
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +        ${pkgs.bash}/bin/bash -c ' \
> +          for exe in "$@"; do \
> +            ${pkgs.coreutils}/bin/ln -sf "$exe" ${cfg.home}/transcode; \
> +          done' IGNORED_FIRST_ARG ${toString cfg.transcoders}
> +      '';
> +      serviceConfig = {
> +        # Needed for Airsonic to find airsonic.war.
> +        WorkingDirectory = "${pkgs.airsonic}/webapps";

"Needed for Airsonic to find airsonic.war"... that refers to the "WorkingDirectory" setting? That's weird... How can it _not_ find the war file that is passed to it on the command line?
