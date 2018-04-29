From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Sun, 29 Apr 2018 22:43:10 +0000
Message-ID: <39576.rc184897598@nixpkgs.nixlore.dev>
In-Reply-To: <39576.rc184896137@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev> <39576.rc184896137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#discussion_r184897598
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
> @@ -39,6 +39,8 @@ let
>      ++ optionals x11Support [ tcl tk libX11 xproto ]
>      ++ optionals stdenv.isDarwin [ CF configd ];
>  
> +  hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false);

@knedlsepp The meaning depends on the context. The point to have this attribute in the first place is to query ```python.hasDistutilsCxxPatch``` from numpy so that its numpy counterpart can be engaged (it won't work otherwise). But PR's are welcome if you still want to change it.
