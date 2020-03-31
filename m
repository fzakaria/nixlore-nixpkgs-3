From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 21:26:48 +0000
Message-ID: <79370.rc401225413@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc401123380@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc401123380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r401225413
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,106 @@ with lib;
> [...]
> +        for f in $( find ${src} -maxdepth 2 -type f -name '${cfg.filter}' ); do
> +          cp -v $f $out/
> +        done
> +      '';
> +
> +  compileDTS = name: f: pkgs.runCommand "${name}-dtbo" {} ''
> +    ${pkgs.dtc}/bin/dtc -I dts ${f} -O dtb -@ -o $out
> +  '';

The principle here is OK too, I think if we're passing `nativeBuildInputs` we may as well use `mkDerivation` here with `buildCommand`.
