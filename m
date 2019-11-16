From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Sat, 16 Nov 2019 10:52:54 +0000
Message-ID: <73469.rc347086735@nixpkgs.nixlore.dev>
In-Reply-To: <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev> <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#discussion_r347086735
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ensmallen/default.nix b/pkgs/development/libraries/ensmallen/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "sha256-pLpBPnFfkqd6M1wbmuxxTb+/XwE1PtcZyLgm7ozwDVk=";
> +  };
> +  buildInputs = [ cmake armadillo ] ++ (lib.optional enableOpenMP openmp);
> +  cmakeFlags = [ "-DUSE_OPENMP=${if enableOpenMP then "ON" else "OFF"}" ];
> +  enableParallelBuilding = true;
> +  meta = with stdenv.lib; {
> +    description = "A header-only C++ library for mathematical optimization";
> +    homepage = "http://ensmallen.org/";

```suggestion
    homepage = "https://ensmallen.org/";
```
