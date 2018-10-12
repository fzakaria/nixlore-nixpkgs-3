From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: enable smartcard support
Date: Fri, 12 Oct 2018 20:18:24 +0000
Message-ID: <48282.rc224903809@nixpkgs.nixlore.dev>
In-Reply-To: <48282.patch.1ae8d8b79340@nixpkgs.nixlore.dev>
References: <48282@nixpkgs.nixlore.dev> <48282.patch.1ae8d8b79340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48282#discussion_r224903809
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcacard/default.nix b/pkgs/development/libraries/libcacard/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  src = fetchurl {
> +    url = "https://www.spice-space.org/download/libcacard/${name}.tar.xz";
> +    sha256 = "1w6y0kiakhg7dgyf8yqpm4jj6jiv17zhy9lp3d7z32q1pniccxk2";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ glib nss ];
> +}

Since this is exposed in `all-packages.nix` it should have the usual `meta` info.
As an alternative, you could make it local to `spice` if it's unlikely to have other uses.
