From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql.withPackages: Fix meta
Date: Thu, 24 Dec 2026 16:35:48 +0000
Message-ID: <606511.rc5048308072@nixpkgs.nixlore.dev>
In-Reply-To: <606511.patch.ba367903843b@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev> <606511.patch.ba367903843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#discussion_r5048308072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224163548.W3c9k-o7Q3zHp6bYzeBX7pwu_GU-l07Akxt3Q6HCKXs@z>

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -74,4 +74,19 @@ buildEnv (finalAttrs: {
>  
>      withPackages = f': recurse (ps: installedExtensions ++ f' ps);
>    };
> +
> +  meta = postgresql.meta // {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

Instead of taking the whole and then overriding some mistakes again, how about something like this instead?

```suggestion
  meta = {
    inherit (postgresql.meta) homepage teams platforms;
```

(this leaves out a few others, like `changelog`, `pkgConfigModules` and `broken`, which I don't think we should take)
