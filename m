From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] polar-bookshelf: init at 1.0.11
Date: Wed, 17 Oct 2018 08:37:13 +0000
Message-ID: <48610.rc225829309@nixpkgs.nixlore.dev>
In-Reply-To: <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev> <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610#discussion_r225829309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +
> +stdenv.mkDerivation rec {
> +  name = "polar-bookshelf-${version}";
> +  version = "1.0.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/burtonator/polar-bookshelf/releases/download/${version}/polar-bookshelf-${version}-amd64.deb";

why fetch a deb? I suppose because it's a electron app, but at least document it.
