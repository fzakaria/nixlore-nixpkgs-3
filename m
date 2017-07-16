From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 21:11:54 +0000
Message-ID: <27433.rc127616884@nixpkgs.nixlore.dev>
In-Reply-To: <27433.rc127616101@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.rc127616101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616884
X-GitHub-Login: zx2c4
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

It doesn't make a difference in terms of WireGuard.

It might make a difference in terms of argv stack space though if you have thousands of peers. So if you go the wg set route, I'd recommend you first set up the device:
```
wg set wg0 private-key ... listen-port ...
```
And then set up each peer separately:
```
wg set wg0 peer ABCDEF= endpoint ... preshared-key ...
wg set wg0 peer FAA1234= endpoint ... preshared-key ...
...
```
Also, keep in mind that @Mic92's suggestion of <(echo whatever) requires bash and won't work with generic sh.
