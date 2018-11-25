From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiohttp: move idna-ssl into propogatedBuildInputs
Date: Sun, 25 Nov 2018 11:19:45 +0000
Message-ID: <51010.rc236069453@nixpkgs.nixlore.dev>
In-Reply-To: <51010.rc236066774@nixpkgs.nixlore.dev>
References: <51010@nixpkgs.nixlore.dev> <51010.rc236066774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51010#discussion_r236069453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -29,8 +29,8 @@ buildPythonPackage rec {
>  
>    checkInputs = [ pytest gunicorn pytest-mock async_generator pytestrunner pytest-timeout ];
>  
> -  propagatedBuildInputs = [ attrs chardet multidict async-timeout yarl ]
> -    ++ lib.optional (pythonOlder "3.7") idna-ssl;
> +  propagatedBuildInputs = [ attrs chardet multidict async-timeout yarl idna-ssl ];
> +    #++ lib.optional (pythonOlder "3.7") idna-ssl;

Yes, let's do that instead.
