From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python uvloop libary: updating, 0.12.2 to 0.13.0
Date: Sat, 31 Aug 2019 11:14:08 +0000
Message-ID: <67735.rc319720506@nixpkgs.nixlore.dev>
In-Reply-To: <67735.rc319713131@nixpkgs.nixlore.dev>
References: <67735@nixpkgs.nixlore.dev> <67735.rc319713131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67735#discussion_r319720506
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -9,16 +9,19 @@
> [...]
>      inherit pname version;
> -    sha256 = "c48692bf4587ce281d641087658eca275a5ad3b63c78297bbded96570ae9ce8f";
> +    sha256 = "0blcnrd5vky2k1m1p1skx4516dr1jx76yyb0c6fi82si6mqd0b4l";
>    };
>  
>    buildInputs = [ libuv ];
>  
> +  # The flake8 config file is not bundled with the pypi release, but

Yeah, I'm also a bit torn. I was kinda just trying to keep the changes as minimal as possible and stay close to upstream, since I'm not the maintainer. Would you prefer us to try and blacklist this test?
