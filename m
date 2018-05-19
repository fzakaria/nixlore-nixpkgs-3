From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Sat, 19 May 2018 04:49:52 +0000
Message-ID: <40470.rc189425050@nixpkgs.nixlore.dev>
In-Reply-To: <40470.rc188942695@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev> <40470.rc188942695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#discussion_r189425050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnl/default.nix b/pkgs/os-specific/linux/libnl/default.nix
> @@ -11,15 +12,30 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ autoreconfHook bison flex pkgconfig ];
> +  nativeBuildInputs = [ autoreconfHook bison flex pkgconfig file ]
> +    ++ lib.optional pythonSupport swig;
> +
> +  postBuild = lib.optionalString (pythonSupport) ''
> +      cd python
> +      ${python}/bin/python setup.py install --prefix=../pythonlib

Try it.

It's a pity building a wheel does not work.

```
${python.interpreter} instead of ${python}/bin/python
```
