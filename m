From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: add alternative url for the source code
Date: Thu, 06 Sep 2018 11:03:51 +0000
Message-ID: <46145.rc215584740@nixpkgs.nixlore.dev>
In-Reply-To: <46145.patch.22fb8ca76893@nixpkgs.nixlore.dev>
References: <46145@nixpkgs.nixlore.dev> <46145.patch.22fb8ca76893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46145#discussion_r215584740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    name = "gildas-${version}";
>  
>    src = fetchurl {
> -    url = "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.gz";
> +    urls = [ "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.gz"

Please also add a comment like:

```nix
# For each new release, the upstream developers of Gildas move the source code of the previous release to a different directory
```
