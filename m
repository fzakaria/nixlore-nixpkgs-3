From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: run tests, fix install tree
Date: Tue, 11 Feb 2020 08:00:46 +0000
Message-ID: <79790.rc377484154@nixpkgs.nixlore.dev>
In-Reply-To: <79790.rc377430809@nixpkgs.nixlore.dev>
References: <79790@nixpkgs.nixlore.dev> <79790.rc377430809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79790#discussion_r377484154
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -22,12 +22,18 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  doCheck = true;
> +  # The cmake install gets tripped up and installs a nix tree into $out, in
> +  # addition to the correct install; clean it up.
> +  postInstall = ''
> +    rm -r $out/nix
> +  '';

Likely an upstream bug. Perhaps some files are installed assuming a relative path.

A similar issue we had with also a cmake build in #76855.
