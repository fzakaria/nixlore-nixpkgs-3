From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Thu, 24 Dec 2026 16:36:38 +0000
Message-ID: <606511.rc5048314388@nixpkgs.nixlore.dev>
In-Reply-To: <606511.patch.e8528262fddd@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev> <606511.patch.e8528262fddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#discussion_r5048314388
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224163638.T9I65qlneaUno0aXG3VaOg64mmcNoj9INxXLNgZrPc8@z>

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -74,4 +74,19 @@ buildEnv (finalAttrs: {
>  
>      withPackages = f': recurse (ps: installedExtensions ++ f' ps);
>    };
> +
> +  meta = postgresql.meta // {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";
> +    description = "${postgresql.meta.description} (with the following external extensions: ${lib.join ", " (map (p: p.meta.name) installedExtensions)})";

```suggestion
    description = "${postgresql.meta.description} (with the following extensions: ${lib.join ", " (map (p: p.meta.name) installedExtensions)})";
```

Not all of these extensions are "external" - we provide some, like the jit extension, but also plpython, plperl and pltcl as extension, even those are from the core PostgreSQL package.
