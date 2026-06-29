From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxigraph: merge definitions with oxigraph package
Date: Mon, 29 Jun 2026 22:36:08 +0000
Message-ID: <529198.rc3495084287@nixpkgs.nixlore.dev>
In-Reply-To: <529198.patch.daa83ca922a8@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev> <529198.patch.daa83ca922a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#discussion_r3495084287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629223608.mq2v91Ovh3nqAUmgCYcNDgsSbxnpx58LS489183x_dA@z>

> diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
> @@ -1,18 +1,27 @@
> [...]
>  let
>    features = [
>      "rustls-webpki"
>      "geosparql"
>      "rdf-12"
>    ];
> +  mkDerivation =
> +    if isNull buildPythonPackage then rustPlatform.buildRustPackage else buildPythonPackage;

```suggestion
  mkDerivation =
    if enablePython then buildPythonPackage else rustPlatform.buildRustPackage;
```
