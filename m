From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 14 Apr 2018 20:53:24 +0000
Message-ID: <38948.rc181563449@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r181563449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,119 @@
> [...]
> +      options = {
> +        name = mkOption {
> +          type = types.str;
> +          default = config._module.args.name;
> +        };
> +        passwordFile = mkOption {
> +          type = types.str;
> +          default = toString <secrets/restic-password>;

we have no convention on `<secrets>` in nix path yet.
