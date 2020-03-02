From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Mon, 02 Mar 2020 18:24:14 +0000
Message-ID: <76723.rc386566992@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc373875776@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc373875776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r386566992
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -1,39 +1,37 @@
> [...]
> +    go generate
> +
> +    CODENAME=$(awk -F "=" '/CODENAME=/ { print $2}' script/binary)
> +
> +    export buildFlagsArray="-ldflags=\
> +      -X github.com/containous/traefik/version.Version=${version} \
> +      -X github.com/containous/traefik/version.Codename=$CODENAME"
>    '';

I'll side with @jokogr: `buildFlagsArray` can't be used here. The best we can do is use `makeFlagsArray`, which is what the nixpkgs manual recommends:

```suggestion
    makeFlagsArray+=("-ldflags=\
      -X github.com/containous/traefik/version.Version=${version} \
      -X github.com/containous/traefik/version.Codename=$CODENAME")

```
