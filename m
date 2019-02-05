From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Tue, 05 Feb 2019 12:10:03 +0000
Message-ID: <55171.rc253837823@nixpkgs.nixlore.dev>
In-Reply-To: <55171.rc253397267@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev> <55171.rc253397267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#discussion_r253837823
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,26 +1,39 @@
> [...]
> +  '';
> +
> +  configureScript = ''
> +    cmake -DCMAKE_INSTALL_PREFIX=$out .
>    '';
>  
>    preBuild = ''
>      makeFlagsArray=("CC=$CC" "REGEXDEFS=-DHAVE_REGEX_H -DPOSIX_REGEX" "LDFLAGS=")

I tested that it is unnecessary and removed them.
