From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Thu, 10 Dec 2026 19:59:31 +0000
Message-ID: <591174.rc4878377848@nixpkgs.nixlore.dev>
In-Reply-To: <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4878377848
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210195931.5-7EKX_xvK48daEiUy3dDRaGr4tYzMfz062TRs54B2g@z>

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

```suggestion     
(
```
gating this on `podConfigFlags` means that if the user sets `cfg.debug` or `cfg.verbose`it won't be applied unless they also set other flags...
