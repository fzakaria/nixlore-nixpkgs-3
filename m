From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 12:36:27 +0000
Message-ID: <28476.rc134738620@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134569662@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134569662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134738620
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +      preStart = ''
> +        # Install transcoders.
> +        ${pkgs.coreutils}/bin/rm -rf ${cfg.home}/transcode ; \
> +        ${pkgs.coreutils}/bin/mkdir -p ${cfg.home}/transcode ; \
> +        ${pkgs.bash}/bin/bash -c ' \
> +          for exe in "$@"; do \
> +            ${pkgs.coreutils}/bin/ln -sf "$exe" ${cfg.home}/transcode; \
> +          done' IGNORED_FIRST_ARG ${toString cfg.transcoders}

see above comment, no longer applies.
