From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bleachbit: 2.0 -> 2.2
Date: Sat, 23 Mar 2019 02:08:17 +0000
Message-ID: <58152.rc268378018@nixpkgs.nixlore.dev>
In-Reply-To: <58152.patch.5be54d01c867@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev> <58152.patch.5be54d01c867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152#discussion_r268378018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bleachbit/default.nix b/pkgs/applications/misc/bleachbit/default.nix
> @@ -1,25 +1,26 @@
> [...]
> -    url = "mirror://sourceforge/bleachbit/${name}.tar.bz2";
> -    sha256 = "0ps98zx4n13q92bq7ykqi6hj3i7brdqgm87i9gk6ibvljp1vxdz9";
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
> +    sha256 = "1yj9bc3k6s1aib7znb79h5rybfv691zz4szxkwf9fm9nr0dws603";
>    };
>  
> +  nativeBuildInputs = [ gettext ];
>    buildInputs = [  pythonPackages.wrapPython ];

```suggestion
```

Unneeded as it's done in `mk-python-derivation.nix`.
