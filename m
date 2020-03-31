From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 18:26:06 +0000
Message-ID: <79370.rc401123380@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r401123380
X-GitHub-Login: Wraul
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

For cross-compiling I had to make this change or else the ARM version  of `dtc` were used.

```suggestion
  compileDTS = name: f: pkgs.callPackage({dtc}: pkgs.runCommand "${name}-dtbo" {
    nativeBuildInputs = [dtc];
  } ''
    dtc -I dts ${f} -O dtb -@ -o $out
  '') {};
```
