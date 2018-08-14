From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Tue, 14 Aug 2018 13:46:53 +0000
Message-ID: <44820.rc209956968@nixpkgs.nixlore.dev>
In-Reply-To: <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r209956968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -41,6 +46,14 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  # configure will happen during the configure phase anyway
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +
>    # https://gitlab.freedesktop.org/geoclue/geoclue/issues/73
>    postInstall = ''
>      sed -i $dev/lib/pkgconfig/libgeoclue-2.0.pc -e "s|includedir=.*|includedir=$dev/include|"

This can be removed in 2.4.12
