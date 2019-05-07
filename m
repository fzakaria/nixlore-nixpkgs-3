From: "isuruf" <isuruf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Tue, 07 May 2019 16:47:30 +0000
Message-ID: <59657.rc281725234@nixpkgs.nixlore.dev>
In-Reply-To: <59657.rc281402903@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.rc281402903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281725234
X-GitHub-Login: isuruf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/symengine/default.nix b/pkgs/development/libraries/symengine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1p7hk163rgn1zzvjlq4vskblry3s2rg5bc7xlr08wfqckfr47bqc";
> +  };
> +
> +  buildInputs = [ cmake gmp flint ];
> +
> +  cmakeFlags = [
> +    "-DWITH_FLINT=ON"

You probably need `-DBUILD_FOR_DISTRIBUTION=yes` to avoid adding `-march=native` by default. (This flag will probably be removed from default flags in the future.) You also need `-DBUILD_SHARED_LIBS=yes` for shared libraries.
