From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 20:48:34 +0000
Message-ID: <27433.rc127616382@nixpkgs.nixlore.dev>
In-Reply-To: <27433.rc127616101@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.rc127616101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616382
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -153,35 +182,43 @@ let
> [...]
>          wantedBy = [ "multi-user.target" ];
> +        script = builtins.concatStringsSep "\n" (lib.flatten([
> +          values.preSetup
> +
> +          ''
> +          ${ipCommand} link del dev "${name}" || true
> +          ${ipCommand} link add dev ${name} type wireguard
> +          ${wgCommand} setconf ${name} /dev/stdin <<EOF

I would use `wg set` instead of creating a wireguard configuration file. Then a key file can be read  directly by `wg` without the need for here-doc. The old attributes can be still used in this scheme using command substitution `<(echo $key)`
