From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sat, 08 Feb 2020 11:42:53 +0000
Message-ID: <76723.rc376705286@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc373875776@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc373875776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r376705286
X-GitHub-Login: jokogr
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

I had them there because of the `CODENAME` variable, which gets evaluated at the `preBuild` phase. Are you sure that `buildFlagsArray` is going to be evaluated properly?
