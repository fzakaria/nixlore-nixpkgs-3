From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Mon, 23 Sep 2019 18:57:00 +0000
Message-ID: <69219.rc327276877@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc327082209@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc327082209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r327276877
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,61 @@
> [...]
> -  name = "${pname}-${version}";
> +
>    src = fetchFromGitHub {
>      owner = "be5invis";
> -    repo ="Iosevka";
> -    rev = "v${version}";
> +    repo = "Iosevka";
> +    rev = version;

Yes, it's a fixed output derivation, so it won't be rebuilt if a derivation with the correct hash already exists in your Nix store.
