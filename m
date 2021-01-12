From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Tue, 12 Jan 2021 11:55:18 +0000
Message-ID: <86912.rc555716367@nixpkgs.nixlore.dev>
In-Reply-To: <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r555716367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fish-fillets-ng/default.nix b/pkgs/games/fish-fillets-ng/default.nix
> @@ -10,18 +11,34 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  postInstall = ''
> +    # Install game data
>      mkdir -p "$out/share/games/fillets-ng/"
>      tar -xf ${data} -C "$out/share/games/fillets-ng/" --strip-components=1
> +
> +    # Install game icon
> +    install -Dm644 ${./icon.xpm} $out/share/pixmaps/fish-fillets-ng.xpm

```suggestion
    mkdir -p $out/share/games/fillets-ng/
    tar -xf ${data} -C $out/share/games/fillets-ng/ --strip-components=1
    install -Dm644 ${./icon.xpm} $out/share/pixmaps/fish-fillets-ng.xpm
```

out can't contain spaces.
