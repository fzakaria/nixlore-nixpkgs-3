From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Thu, 24 Dec 2026 16:40:31 +0000
Message-ID: <606511.rc5048344325@nixpkgs.nixlore.dev>
In-Reply-To: <606511.patch.6fd7d3d5aeac@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev> <606511.patch.6fd7d3d5aeac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#discussion_r5048344325
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224164031.EprIgg0EYSTnycqy025KLnnev4oIU2neLRAHWUDz9jY@z>

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -74,4 +74,19 @@ buildEnv (finalAttrs: {
> [...]
> +  meta = postgresql.meta // {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";
> +    description = "${postgresql.meta.description} (with the following external extensions: ${lib.join ", " (map (p: p.meta.name) installedExtensions)})";
> +    outputsToInstall = [ "out" ];
> +    license = lib.licenses.AND (
> +      [
> +        # Nixpkgs
> +        lib.licenses.mit

Note my comment in https://github.com/NixOS/nixpkgs/pull/562151#issuecomment-5630297593 listed two possible ways to approach the question of "what is the license of a buildEnv result". I don't believe the answer with Nixpkgs' license is a good one, though.

*A lot* of packages have files in them, that are only available in Nixpkgs and not the upstream source. These would, technically, all also have the MIT license for Nixpkgs applied. I don't think we should start this pattern here.


```suggestion
```
