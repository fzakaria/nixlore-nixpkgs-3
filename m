From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: 1.5.3 -> 2.0.0
Date: Fri, 20 Jan 2017 16:30:58 +0000
Message-ID: <22003.rc97106680@nixpkgs.nixlore.dev>
In-Reply-To: <22003.rc97060873@nixpkgs.nixlore.dev>
References: <22003@nixpkgs.nixlore.dev> <22003.rc97060873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22003#discussion_r97106680
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -15,32 +16,35 @@ assert enableTk -> (tcl != null)
> [...]
>    };
>  
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
>  
>    XDG_RUNTIME_DIR = "/tmp";
>  
> -  buildInputs = [ python which sphinx stdenv ]
> +  uildInputs = [ python which sphinx stdenv ]

I’ve fixed and re-pushed it.

I am (re) running `nox-review` to be sure but that might take some time before I have rebuilt everything (I’ve have had to `nix-collect-garbage` since I did my previous testing)
