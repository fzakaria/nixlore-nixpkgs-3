From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sat, 03 Dec 2016 06:29:11 +0000
Message-ID: <20869.rc90752037@nixpkgs.nixlore.dev>
In-Reply-To: <20869.rc90751100@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev> <20869.rc90751100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#discussion_r90752037
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -318,6 +319,16 @@ let
>        '';
>      };
>  
> +    hostPort = mkOption {
> +      type = types.nullOr types.string;

I'd make it a submodule, like this (with missing `example`/`description` attrs):
```nix
{
  type = types.listOf (types.submodule {
    options = {
      protocol = mkOption {
        type = types.str;
        default = "tcp";
      };
      hostPort = mkOption {
        type = types.int;
      };
      containerPort = mkOption {
        type = types.nullOr types.int;
        default = null;
      };
    };
  });
}
```
