From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Google Compute Engine image module
Date: Mon, 26 Nov 2018 03:54:51 +0000
Message-ID: <49854.rc236115899@nixpkgs.nixlore.dev>
In-Reply-To: <49854.rc235972067@nixpkgs.nixlore.dev>
References: <49854@nixpkgs.nixlore.dev> <49854.rc235972067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49854#discussion_r236115899
X-GitHub-Login: dingxiangfei2009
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

Alright, gonna re-formulate this into a module.
