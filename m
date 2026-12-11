From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Fri, 11 Dec 2026 03:45:49 +0000
Message-ID: <591174.rc4882812505@nixpkgs.nixlore.dev>
In-Reply-To: <591174.rc4878377848@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.rc4878377848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4882812505
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211034549.olRcdlEtT5l3d7nUcLOoA9AkqReMdA560KM1sf61r6E@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -875,9 +876,9 @@ in
> [...]
> -          MOVIM_VERSION="${package.version}"
> +          MOVIM_VERSION="${cfg.finalPackage.version}"
>            if [[ ! -f "${cfg.dataDir}/.migration-version" ]] || [[ "$MOVIM_VERSION" != "$(<${cfg.dataDir}/.migration-version)" ]]; then
> -            ${package}/bin/movim-composer movim:migrate && echo $MOVIM_VERSION > ${cfg.dataDir}/.migration-version
> +            ${cfg.finalPackage}/bin/movim-composer movim:migrate && echo $MOVIM_VERSION > ${cfg.dataDir}/.migration-version
>            fi
>          ''
>          + lib.optionalString (podConfigFlags != "") (

~~Yeah, I don’t know _what_ the original idea is here; let me take a look…~~

Ah, this is part `movim-data-setup`. Flags set in the NixOS config will set the config in the DB. If there is no config, then there is no command. If the command isn’t run, then yeah, we don’t need these flags applied.
