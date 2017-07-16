From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 20:44:56 +0000
Message-ID: <27433.rc127616258@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616258
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -153,35 +182,43 @@ let
> [...]
>    generateUnit = name: values:
> +    assert (values.privateKey != null || values.privateKeyFile != null);
>      nameValuePair "wireguard-${name}"
>        {
>          description = "WireGuard Tunnel - ${name}";
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
> +        script = builtins.concatStringsSep "\n" (lib.flatten([

Why did you change this from ExecStart to script? Just curious...
