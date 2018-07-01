From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 15:28:09 +0000
Message-ID: <42748.rc199352873@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199352873
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,414 @@ let
> [...]
> +            type = types.str;
> +            default = "public.crt";
> +            description = ''
> +              The name of public X.509 certificate (chain) file in PEM format
> +              for this policy to be found in the <literal>baseDirectory</literal>,
> +              or the absolute path to the certificate file. It is mandatory
> +              that a certificate can be found or generated.
> +

To get the docs rendered as intended, these spaces need to have a
```
</para>
<para>
```
Also applies to the other options where this is used.
