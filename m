From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Sat, 08 Sep 2018 16:10:01 +0000
Message-ID: <45644.rc216134176@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc216133423@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc216133423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r216134176
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
> @@ -11,7 +11,12 @@ buildPythonPackage rec {
>      sha256 = "3969b3c375c0f3fb60ff1645621ebf2f39fb697a53851620705f27ed7b283097";
>    };
>  
> -  buildInputs = [ hidapi pycrypto pillow protobuf future ecpy ];
> +  buildInputs = [

I just added my new dependencies where the others already were. Yes, it seems that it should be `propagatedBuildInputs`. I'll fix. Thanks.
