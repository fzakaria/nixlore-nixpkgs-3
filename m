From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: fix output and cmake
Date: Mon, 06 Jan 2020 19:11:52 +0000
Message-ID: <76937.rc363438402@nixpkgs.nixlore.dev>
In-Reply-To: <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
References: <76937@nixpkgs.nixlore.dev> <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76937#discussion_r363438402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -12,14 +12,21 @@ stdenv.mkDerivation rec {
>    };
>  
>    preConfigure = ''
> -    cmakeFlags="-DBUILD_SHARED_LIBS=ON -DPETSC=off"
> +    cmakeFlags="-DBUILD_SHARED_LIBS=ON

Could we convert this to `cmakeFlags` attribute passed to `mkDerivation`? See also #72074.
