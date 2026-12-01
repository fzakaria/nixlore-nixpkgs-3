From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 19:08:09 +0000
Message-ID: <595970.rc4759451342@nixpkgs.nixlore.dev>
In-Reply-To: <595970.rc4758375019@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.rc4758375019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4759451342
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201190809.WPcax5tr72pRjB1k_MarJoO1knniB4sWFiean9DPPLA@z>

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

Well, it's one of the crates. Is there a more subtle way to solve this?

In the meantime I've added comments to be more clear of the intention - do they suffice?
