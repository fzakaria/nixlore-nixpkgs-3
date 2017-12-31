From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: init at 6.17
Date: Sun, 31 Dec 2017 05:09:43 +0000
Message-ID: <33157.rc159133876@nixpkgs.nixlore.dev>
In-Reply-To: <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev> <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157#discussion_r159133876
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/beegfs.nix b/nixos/modules/services/network-filesystems/beegfs.nix
> @@ -0,0 +1,344 @@
> [...]
> +  # wrappers to beegfs tools. Avoid typing path of config files
> +  utilWrappers = mapAttrsToList ( name: cfg:
> +      ( pkgs.runCommand "beegfs-utils-${name}" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
> +        mkdir -p $out/bin
> +
> +        makeWrapper ${pkgs.beegfs}/bin/beegfs-check-servers \
> +                    $out/bin/beegfs-check-servers-${name} \
> +                    --add-flags -c --add-flags "${configClientFilename name}" \

`--add-flags "-c ${configClientFilename name}"` is also supported.
