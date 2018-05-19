From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Sat, 19 May 2018 05:17:28 +0000
Message-ID: <40470.rc189425597@nixpkgs.nixlore.dev>
In-Reply-To: <40470.rc188942695@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev> <40470.rc188942695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#discussion_r189425597
X-GitHub-Login: teto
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

I tried it and it generates the folder so that I don't need the postFixup phase anymore \o/
