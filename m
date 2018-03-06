From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Tue, 06 Mar 2018 22:53:19 +0000
Message-ID: <35545.rc172688441@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc172683937@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc172683937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r172688441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libtiff
> +    libjpeg
> +    fftw
> +    exiv2
> +    lensfun

This should do it.
```
  cmakeFlags = [
    "-DBUNDLED_EXIV2=OFF"
    "-DBUNDLED_LENSFUN=OFF"
    "-DBUNDLED_GEXIV2=OFF"
  ];
```
