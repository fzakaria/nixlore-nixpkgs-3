From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sun, 02 Feb 2020 21:09:53 +0000
Message-ID: <76723.rc373875301@nixpkgs.nixlore.dev>
In-Reply-To: <76723.patch.9360e3723dd9@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.patch.9360e3723dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r373875301
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -1,39 +1,37 @@
> [...]
> -      CODENAME=$(awk -F "=" '/CODENAME=/ { print $2}' script/binary)
> -      go build -ldflags "\
> -        -X github.com/containous/traefik/version.Version=${version} \
> -        -X github.com/containous/traefik/version.Codename=$CODENAME \
> -      " -a -o $bin/bin/traefik ./cmd/traefik
> -    )
> -    runHook postBuild
> +  goPackagePath = "github.com/containous/traefik";

```suggestion
```
This is unused by `buildGoModule`.
