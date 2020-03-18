From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Wed, 18 Mar 2020 11:18:11 +0000
Message-ID: <76723.rc394272391@nixpkgs.nixlore.dev>
In-Reply-To: <76723.patch.9360e3723dd9@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.patch.9360e3723dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r394272391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -1,39 +1,36 @@
> [...]
> -        -X github.com/containous/traefik/version.Codename=$CODENAME \
> -      " -a -o $bin/bin/traefik ./cmd/traefik
> -    )
> -    runHook postBuild
> +  modSha256 = "1mdzjc9v54b0gc8f97gpdgym1dxhyc1p1qivgfvjraj3vgfc7i5g";
> +  subPackages = [ "cmd/traefik" ];
> +
> +  buildInputs = [ go-bindata ];

```suggestion
  nativeBuildInputs = [ go-bindata ];
```
