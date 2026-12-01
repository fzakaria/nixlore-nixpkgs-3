From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 17:44:11 +0000
Message-ID: <595970.rc4758375019@nixpkgs.nixlore.dev>
In-Reply-To: <595970.patch.f38aea828892@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.patch.f38aea828892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4758375019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201174411.rroo8jb_9aYOhFA4c6sojA-T6eWv-5SVPwthOOraFqw@z>

> diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
> @@ -159,6 +188,13 @@ let
> [...]
>      dontUseCmakeConfigure = true;
>  
> +    dontUseCargoParallelTests = true;
> +    postPatch = ''
> +      for dir in "$cargoDepsCopy"/source-git-*/rune-0.0.1; do
> +        ln -sfn rune-0.0.1 "$(dirname "$dir")/rune"
> +      done
> +    '';

That is very odd. We should add a comment here
