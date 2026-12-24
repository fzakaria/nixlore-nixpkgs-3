From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Thu, 24 Dec 2026 17:04:14 +0000
Message-ID: <606511.rc5048524580@nixpkgs.nixlore.dev>
In-Reply-To: <606511.rc5048344325@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev> <606511.rc5048344325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#discussion_r5048524580
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224170414.faVrlvLnRi71sm0Kzfs52EfysIo9RXSb5CKS12HVnOI@z>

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

Yeah, true.
