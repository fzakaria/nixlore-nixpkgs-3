From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 22:58:03 +0000
Message-ID: <84004.rc402643439@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402643439
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +assert stdenv.cc.isGNU;
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-json";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/guile-json/${name}.tar.gz";

```suggestion
    url = "mirror://savannah/guile-json/${pname}.tar.gz";
```

Is this what it should be? Fails to eval because of this (ran nixpkgs-review locally to discover that).
