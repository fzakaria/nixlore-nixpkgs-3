From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/gcc ng
Date: Thu, 29 Nov 2018 00:26:36 +0000
Message-ID: <40637.rc237313885@nixpkgs.nixlore.dev>
In-Reply-To: <40637.patch.60e2923c4caf@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev> <40637.patch.60e2923c4caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637#discussion_r237313885
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix b/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
> +    sha256 = "0p71bij6bfhzyrs8676a8jmpjsfz392s2rg862sdnsk30jpacb43";
> +  };
> +
> +  buildInputs = [
> +    gmp mpfr libmpc #libelf

```suggestion
    gmp mpfr libmpc
```
Or add a comment as to why it is left here
