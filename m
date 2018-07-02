From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 23:10:21 +0000
Message-ID: <42748.rc199645234@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199645234
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> +              directory holding trusted certificates as defined by the
> +              <option>trustedDir</option> option.</para>
> +            '';
> +          };
> +
> +          revokedDir = mkOption {
> +            type = types.path;
> +            default = "${cfg.directories.certificates}/${name}/revoked";

Currently, when the user sets `baseDirectory` of some policy, the `revokedDir` still uses the "old" default base directory (`"${cfg.directories.certificates}/${name}"`). To have it use the policies `baseDirectory`, you can add `config` to the submodules arguments (next to `name`), and use `default = "${config.baseDirectory}/revoked"`

Same for `trustedDirs`
