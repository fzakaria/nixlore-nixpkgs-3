From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rdma-core: 27.0 -> 28.0, update RXE module
Date: Thu, 12 Mar 2020 18:11:36 +0000
Message-ID: <81277.rc391803894@nixpkgs.nixlore.dev>
In-Reply-To: <81277.patch.2c7f8d56dce1@nixpkgs.nixlore.dev>
References: <81277@nixpkgs.nixlore.dev> <81277.patch.2c7f8d56dce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81277#discussion_r391803894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rxe.nix b/nixos/modules/services/networking/rxe.nix
> @@ -5,19 +5,16 @@ with lib;
> [...]
>  
> -  stopScript = pkgs.writeShellScriptBin "rxe-stop" ''
> -    ${runRxeCmd "remove" cfg.interfaces }
> -    ${pkgs.rdma-core}/bin/rxe_cfg -n stop
> -  '';
> +  stopScript = pkgs.writeShellScriptBin "rxe-stop"
> +    ( concatStringsSep "\n" ( map (x:
> +    "${pkgs.iproute}/bin/rdma link delete rxe_${x}" )

In theory one could pass a list to ExecStart/ExecStop. This would save the creation of two derivations and makes the service a bit more readable/easier to debug, since it contains all executed commands directly
