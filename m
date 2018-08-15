From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Wed, 15 Aug 2018 10:15:32 +0000
Message-ID: <45045.rc210226150@nixpkgs.nixlore.dev>
In-Reply-To: <45045.patch.0f063f97a6db@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev> <45045.patch.0f063f97a6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#discussion_r210226150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
> @@ -1,28 +1,33 @@
> [...]
> -    sha256 = "043nqxlj030a3wvd6x4c9z8fjarjjjsl2pjarl0nn70ig6kzswsi";
> +    url = "mirror://gnome/sources/gupnp/${stdenv.lib.versions.majorMinor version}/gupnp-${version}.tar.xz";
> +    sha256 = "1fyb6yn75vf2y1b8nbc1df572swzr74yiwy3v3g5xn36wlp1cjvr";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  patches = [
> +    ./fix-requires.patch

https://bugzilla.gnome.org/show_bug.cgi?id=685477 suggests this might actually be a bug in `gupnp-igd` and other packages that fail to build without this.
