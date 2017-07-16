From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 20:38:14 +0000
Message-ID: <27433.rc127616101@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616101
X-GitHub-Login: aristidb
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

I switched from script to ExecStart because ExecStart did not like my heredoc. It is like this because with a heredoc I could avoid having to create a temporary file and having to make sure it has locked down permissions.
