From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 07:56:39 +0000
Message-ID: <85984.rc415008855@nixpkgs.nixlore.dev>
In-Reply-To: <85984.rc415001076@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev> <85984.rc415001076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#discussion_r415008855
X-GitHub-Login: xaverdh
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

Nix will replace it by the actual store path of the "out" output (in this case there is only one output anyway which is "out" by default, so it just means the store path of the package). Its somewhat documented in the [nix manual](https://nixos.org/nix/manual/) (search for placeholder there).
