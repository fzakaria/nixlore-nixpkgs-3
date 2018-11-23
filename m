From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Google Compute Engine image module
Date: Fri, 23 Nov 2018 15:28:31 +0000
Message-ID: <49854.rc235972067@nixpkgs.nixlore.dev>
In-Reply-To: <49854.patch.bf967e6f9a88@nixpkgs.nixlore.dev>
References: <49854@nixpkgs.nixlore.dev> <49854.patch.bf967e6f9a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49854#discussion_r235972067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -8,17 +8,17 @@ in
> [...]
>        tar -Szcf nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.raw.tar.gz disk.raw
>        rm $out/disk.raw
>        popd
>      '';
> -    configFile = <nixpkgs/nixos/modules/virtualisation/google-compute-config.nix>;
> +    configFile = ./google-compute-config.nix;
>      format = "raw";
>      inherit diskSize;

Indeed this `diskSize` should become a module option instead.
