From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Tue, 05 Sep 2017 09:31:40 +0000
Message-ID: <28958.rc136938273@nixpkgs.nixlore.dev>
In-Reply-To: <28958.patch.55cf4394f6a3@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev> <28958.patch.55cf4394f6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#discussion_r136938273
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
> @@ -30,11 +33,16 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildPhase = ''
> +    export BOOST_INCLUDEPATH="${boost.dev}/include"
> +    export BOOST_LIBRARYPATH="${boost}/lib"
>      export SLIC3R_NO_AUTO=true
>      export PERL5LIB="./xs/blib/arch/:./xs/blib/lib:$PERL5LIB"
> +    export LD=g++

I would propose to change this line to:
``export LD=$CXX``
or 
``unset LD``
both should work :)
