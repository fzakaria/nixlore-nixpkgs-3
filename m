From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 08:06:31 +0000
Message-ID: <38577.rc179939344@nixpkgs.nixlore.dev>
In-Reply-To: <38577.rc179937763@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.rc179937763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179939344
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/openzwave/default.nix b/pkgs/misc/drivers/openzwave/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ doxygen libxml2 git which pkgconfig graphviz-nox ];
> +  buildInputs = [ udev ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=("DESTDIR=$out")
> +    makeFlagsArray+=("PREFIX=$out")
> +    makeFlagsArray+=("pkgconfigdir=lib/pkgconfig")
> +    makeFlagsArray+=("sysconfigdir=etc/openzwave")

It doesn't seem to work like the docs suggests:

```
  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX=$(out)"
    "pkgconfigdir=lib/pkgconfig"
    "sysconfigdir=etc/openzwave"
  ];
```

Doesn't build and it seems like the issue is with `$out` because it outputs this:
```
build flags: SHELL=/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash DESTDIR=\$\(out\) PREFIX=\$\(out\) pkgconfigdir=lib/pkgconfig sysconfigdir=etc/openzwave
```
