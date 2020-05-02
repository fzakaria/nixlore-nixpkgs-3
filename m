From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 02 May 2020 13:54:33 +0000
Message-ID: <79370.rc418961892@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc400890076@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc400890076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r418961892
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,106 @@ with lib;
> [...]
> +  filterDTBs = src: if isNull cfg.filter
> +    then "${src}/dtbs"
> +    else
> +      pkgs.runCommand "dtbs-filtered" {} ''
> +        mkdir -p $out
> +        for f in $( find ${src} -maxdepth 2 -type f -name '${cfg.filter}' ); do
> +          cp -v $f $out/
> +        done

Integrating this with small change of `cd ${src}/dtbs` -> `cd ${src}` not to restrict `src` to have to contain `dtbs` subfolder.
