From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perkeep: 20170505 -> 0.10.1
Date: Sat, 21 Jul 2018 17:23:40 +0000
Message-ID: <43840.rc204216277@nixpkgs.nixlore.dev>
In-Reply-To: <43840.patch.928c93ea7bf6@nixpkgs.nixlore.dev>
References: <43840@nixpkgs.nixlore.dev> <43840.patch.928c93ea7bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43840#discussion_r204216277
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
> @@ -1,72 +1,32 @@
> [...]
> -    substituteInPlace ./make.go \
> -      --replace "goVersionMinor  = '8'" "goVersionMinor  = '9'" \
> -      --replace "gopherJSGoMinor = '8'" "gopherJSGoMinor = '9'"
> -  '';
> +  goPackagePath = "perkeep.org";
>  
> -  buildInputs = [ git go ];
> +  buildInputs = [ go ];

@Mic92 `go` was imported in the `stdenv.mkDerivation` because perkeep [insists on using a specific version of Go](https://github.com/perkeep/perkeep/blob/022e7ddd80f3cc7fb24b0d01fa27dbf5c7f511a1/make.go#L765-L800). How to tell `buildGoPackage` to use a specific version of Go? It's always adding `go` to both nativeBuildInputs and buildInputs, so I'm not sure that my setting it here actually makes it use this go version or not.
