From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.2.1 -> 1.2.3
Date: Sat, 05 Jan 2019 00:06:39 +0000
Message-ID: <53425.rc245453536@nixpkgs.nixlore.dev>
In-Reply-To: <53425.patch.dd06999e328a@nixpkgs.nixlore.dev>
References: <53425@nixpkgs.nixlore.dev> <53425.patch.dd06999e328a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53425#discussion_r245453536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -19,10 +19,10 @@ in stdenv.mkDerivation {
> [...]
>    src = fetchurl {
>      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -    sha256 = "126b3lsh4gkyajsqm2c8l6wqr4dd7m26krz2527khmlps0lxdhg1";
> +    sha256 = "11qpgincndahq96rbm2kgcy9kw5n9cmbbilsrqcqcyk7mvv464sl";
>    };
>  
> -  outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
> +  outputs = [ "out" "dev" "devdoc" "man" "installedTests" ];

Weird, I am getting the circular dependency but cannot `grep` the `lib` references in the `out`
