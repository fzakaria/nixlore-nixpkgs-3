From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsstv: 9.2.6 -> 9.4.4; cleanup
Date: Mon, 06 Jan 2020 11:43:09 +0000
Message-ID: <76991.rc363260935@nixpkgs.nixlore.dev>
In-Reply-To: <76991.patch.304d6cf8e78c@nixpkgs.nixlore.dev>
References: <76991@nixpkgs.nixlore.dev> <76991.patch.304d6cf8e78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76991#discussion_r363260935
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qsstv/default.nix b/pkgs/applications/radio/qsstv/default.nix
> @@ -20,27 +20,12 @@ stdenv.mkDerivation rec {
> [...]
> -  };
> -
>    installPhase = ''
> -    # Install binary to the right location
> -    make install INSTALL_ROOT=$out
> -    mv $out/usr/bin $out/
> -    rm -r $out/usr
> +    # Install binary

`make install` is already the default for `installPhase`. Instead of overriding `installPhase` you can now put the installation of the icon in `postInstall`.
