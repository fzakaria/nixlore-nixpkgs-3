From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] futo-restic-proxy, futo-restic: init; nixos/immich: Option to include FUTO Restic backups packages
Date: Mon, 21 Dec 2026 13:09:08 +0000
Message-ID: <604904.rc5001573205@nixpkgs.nixlore.dev>
In-Reply-To: <604904.patch.05df5acb5660@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev> <604904.patch.05df5acb5660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904#discussion_r5001573205
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -463,7 +467,18 @@ in
> [...]
> +            pkgs.futo-restic
> +            pkgs.futo-restic-proxy
> +          ]
> +        else
> +          [
> +            pkgs.restic
> +          ]
> +      );

Is there any reason one could want `restic` over `futo-restic`? I think the choice might be more restic vs no restic at all.
I haven't looked much into the backups situation. I heard they're gonna allow backups to S3, is that going to be better with `futo-restic` too?

I think it's the futo-restic-proxy that enables the progress monitoring, etc, that you mentioned.

I can see two worlds:
- we have `futo-backups.enable` enabled by default, and it adds `futo-restic` and `futo-restic-proxy`. This is the best for overall compatibility, but adds a non-free dependency by default, which might be a no-go.
- we have it disabled by default, which adds no extra package (not even `restic`). If we do this, I suggest we patch immich to change the error message on the web app to include NixOS instructions, so that it is very obvious what to do.
