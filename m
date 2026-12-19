From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iodine: 0.8.0 -> 0.9.1
Date: Sat, 19 Dec 2026 02:59:25 +0000
Message-ID: <598749.rc4985837011@nixpkgs.nixlore.dev>
In-Reply-To: <598749.patch.3bedb2cc785b@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev> <598749.patch.3bedb2cc785b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749#discussion_r4985837011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219025925.KGTrpRxcpTyFFMCXbgRRsT0ZOBBB9Dm9EGVaVjpSnEM@z>

> diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
> @@ -1,29 +1,56 @@
> [...]
> -    hash = "sha256-0vDl/F/57puugrEdOtdlpNPMF9ugO7TP3KLWo/7bP2k=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vXxQqXr2qgU6eQeYjByrpG0H925yZoMfrOklqYKprXo=";
>    };
>  
> -  buildInputs = [ zlib ];
> +  patches = [
> +    (fetchpatch2 {

```suggestion
    # Fix tests in the nix sandbox
    (fetchpatch2 {
```
