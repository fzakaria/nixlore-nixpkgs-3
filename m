From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packges.sqlalchemy: disable mem tests on darwin
Date: Mon, 18 Nov 2019 03:22:48 +0000
Message-ID: <73248.rc347189095@nixpkgs.nixlore.dev>
In-Reply-To: <73248.patch.85dfa4eca693@nixpkgs.nixlore.dev>
References: <73248@nixpkgs.nixlore.dev> <73248.patch.85dfa4eca693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73248#discussion_r347189095
X-GitHub-Login: marsam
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

I think these only fail on darwin Python3.8 https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.sqlalchemy.x86_64-darwin https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.sqlalchemy.x86_64-darwin. 
Upstream disabled `MemUsageTest` for windows, maybe we can ask the the same for darwin https://github.com/sqlalchemy/sqlalchemy/issues/4946
