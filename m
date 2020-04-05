From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Sun, 05 Apr 2020 16:30:04 +0000
Message-ID: <84362.rc403725167@nixpkgs.nixlore.dev>
In-Reply-To: <84362.patch.fb4271507b72@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.patch.fb4271507b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r403725167
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -20,36 +19,35 @@ assert enableTk -> (tcl != null)
> [...]
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
> -
>    XDG_RUNTIME_DIR = "/tmp";
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ python which sphinx stdenv ]
> +  buildInputs = [ python which sphinx ]

drop python as well, already supplied
