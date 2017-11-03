From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nix-shell command example in python docs
Date: Fri, 03 Nov 2017 16:06:36 +0000
Message-ID: <31197.rc148825933@nixpkgs.nixlore.dev>
In-Reply-To: <31197.patch.c67a6482a3b7@nixpkgs.nixlore.dev>
References: <31197@nixpkgs.nixlore.dev> <31197.patch.c67a6482a3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31197#discussion_r148825933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -165,7 +165,7 @@ run the script in the `python3` shell.
>  
>  ```py
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i 'python3.withPackages(ps: [ps.numpy])'
> +#! nix-shell -i python3 -p 'python3.withPackages(ps: [ps.numpy])'

`python3.withPackages(ps: [ps.numpy])` is a bit different here from `pythonPackages`. It will return something like a wrapped python interpreter, that includes all python packages gives as argument.
But you are right, the example does seem to work here. Maybe `! nix-shell -i python3 -p python3Packages.numpy` is better then.
