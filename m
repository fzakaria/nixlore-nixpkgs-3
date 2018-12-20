From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: migrate to using buildGoPackage
Date: Thu, 20 Dec 2018 10:59:39 +0000
Message-ID: <52563.rc243231902@nixpkgs.nixlore.dev>
In-Reply-To: <52563.patch.17ddcccb56fb@nixpkgs.nixlore.dev>
References: <52563@nixpkgs.nixlore.dev> <52563.patch.17ddcccb56fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52563#discussion_r243231902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -14,34 +13,37 @@ stdenv.mkDerivation rec {
> [...]
> +    make man
> +    manRoot="$man/share/man"
> +    mkdir -p "$manRoot"
> +    for manFile in man/*; do
> +      manName="$(basename "$manFile")" # "docker-build.1"
> +      number="$(echo $manName | rev | cut -d'.' -f1 | rev)"
> +      mkdir -p "$manRoot/man$number"
> +      gzip -c "$manFile" > "$manRoot/man$number/$manName.gz"

I think we automatically compress manpages.
