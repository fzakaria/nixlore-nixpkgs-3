From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge-gtk: Add support for libspiro.
Date: Fri, 10 Feb 2017 13:06:55 +0000
Message-ID: <22521.rc100530581@nixpkgs.nixlore.dev>
In-Reply-To: <22521.patch.4cd7b284e8b1@nixpkgs.nixlore.dev>
References: <22521@nixpkgs.nixlore.dev> <22521.patch.4cd7b284e8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22521#discussion_r100530581
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspiro/default.nix b/pkgs/development/libraries/libspiro/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/fontforge/libspiro/releases/download/${version}/${name}.tar.gz";
> +    sha256 = "0z4zpxd3nwwchqdsbmmjbp13aw5jg8v5p1993190bpykkrjlh6nv";
> +  };
> +
> +  nativeBuildInputs = [pkgconfig];
> +
> +  meta = with stdenv.libs; {

`stdenv.libs` should be `stdenv.lib`.
