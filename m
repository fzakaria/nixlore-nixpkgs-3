From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 17:39:37 +0000
Message-ID: <21643.rc94628172@nixpkgs.nixlore.dev>
In-Reply-To: <21643.patch.a6e3d713614d@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev> <21643.patch.a6e3d713614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#discussion_r94628172
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
> @@ -113,6 +113,7 @@ let
>         # will think the wrapper is the original. As long as the wrapper has
>         # the same path as the original, this is OK.
>         wrapProgram "$out/pypy-c/pypy-c" \
> +         --set TIX_LIBRARY ${tix}/lib \

grepping the PyPy source code gave me the following file that needs to be patched
```
lib-python/2.7/lib-tk/Tix.py:        tixlib = os.environ.get('TIX_LIBRARY')
```
