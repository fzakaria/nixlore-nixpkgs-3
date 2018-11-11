From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable cross compilation for cpython 2.7
Date: Sun, 11 Nov 2018 20:40:37 +0000
Message-ID: <50245.rc232503526@nixpkgs.nixlore.dev>
In-Reply-To: <50245.patch.869997ad6ee2@nixpkgs.nixlore.dev>
References: <50245@nixpkgs.nixlore.dev> <50245.patch.869997ad6ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50245#discussion_r232503526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -176,10 +178,15 @@ let
>      LIBRARY_PATH = makeLibraryPath paths;
>    };
>  
> +  # Python 2.7 needs this
> +  crossCompileEnv = if stdenv.hostPlatform != stdenv.buildPlatform

You can simplify this with optionalAttrs.
