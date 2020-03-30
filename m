From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xow: init at 0.4
Date: Mon, 30 Mar 2020 04:15:45 +0000
Message-ID: <83732.rc399918354@nixpkgs.nixlore.dev>
In-Reply-To: <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
References: <83732@nixpkgs.nixlore.dev> <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83732#discussion_r399918354
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "medusalix";
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "0m722yc8cyz8ziwvmjdyvwpkgp7bpj1g88d8jrmmq24jm9ns5w9x";
> +  };
> +
> +  makeFlags = [ "BUILD=RELEASE" "VERSION=${version}" "DESTDIR=$(out)" ];

1. Please make these one per line.

2. Also you should not use `DESTDIR` but change prefix and other variables that need to be changed: 

https://github.com/medusalix/xow/blob/a6bbfe4e7a3a3d3559ff7bf57f63c1bedfb5373c/Makefile#L17-L22

(see https://github.com/NixOS/nixpkgs/issues/65718)

3. Use `${placeholder "out"}` instead of `$(out)`. The former is Nix feature while the latter relies on `make` to interpolate it.
