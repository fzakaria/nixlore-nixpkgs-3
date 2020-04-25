From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 07:06:51 +0000
Message-ID: <85984.rc415001076@nixpkgs.nixlore.dev>
In-Reply-To: <85984.patch.21ec1f5eadc5@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev> <85984.patch.21ec1f5eadc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#discussion_r415001076
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -7,29 +7,25 @@ assert stdenv.lib.versionOlder kernel.version "5.6";
> [...]
>  
> +  preBuild = "cd src";
>    buildFlags = [ "module" ];
> -  installTargets = [ "module-install" ];
> +
> +  installFlags = [ "-C" KERNELDIR "M=$(PWD)" "WIREGUARD_VERSION=${version}"];
> +  installTargets = [ "modules_install" ];
> +  INSTALL_MOD_PATH = placeholder "out";

n00b question: what does `placeholder` do?
