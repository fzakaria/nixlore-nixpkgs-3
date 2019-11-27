From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packges.sqlalchemy: disable mem tests on darwin
Date: Wed, 27 Nov 2019 18:51:48 +0000
Message-ID: <73248.rc351449338@nixpkgs.nixlore.dev>
In-Reply-To: <73248.rc347189095@nixpkgs.nixlore.dev>
References: <73248@nixpkgs.nixlore.dev> <73248.rc347189095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73248#discussion_r351449338
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -25,7 +25,9 @@ buildPythonPackage rec {
>  
>    dontUseSetuptoolsCheck = true;
>  
> -  disabledTests = lib.optionals isPy35 [ "exception_persistent_flush_py3k "];
> +  # disable mem-usage tests on mac, has trouble serializing pickle files
> +  disabledTests = lib.optionals isPy35 [ "exception_persistent_flush_py3k "]
> +    ++ lib.optionals stdenv.isDarwin [ "MemUsageWBackendTest" "MemUsageTest" ];

most likely, but I don't have a darwin environment to repro this.
