From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Fri, 06 Dec 2019 00:14:07 +0000
Message-ID: <66390.rc354612346@nixpkgs.nixlore.dev>
In-Reply-To: <66390.r327932769@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.r327932769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r354612346
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "buddhi1980";
> +    repo = "mandelbulber2";
> +    rev = version;
> +    sha256 = "043dks9fimhradyhdzqdc6lb9z0x9lkj3szj10751g424lppp207";
> +  };
> +
> +  nativeBuildInputs = [ qmake qttools ];
> +  buildInputs = [ qtbase qtmultimedia libpng gsl libsndfile lzo ] ++

```suggestion
  nativeBuildInputs = [
    qmake
    qttools
  ];

  buildInputs = [
    qtbase
    qtmultimedia
    libpng
    gsl
    libsndfile
    lzo
  ] ++ lib.optionals withOpencl [
    opencl-clhpp
    ocl-icd
  ];
```
