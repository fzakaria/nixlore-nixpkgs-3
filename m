From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nix-shell command example in python docs
Date: Fri, 03 Nov 2017 17:44:20 +0000
Message-ID: <31197.rc148850406@nixpkgs.nixlore.dev>
In-Reply-To: <31197.rc148825933@nixpkgs.nixlore.dev>
References: <31197@nixpkgs.nixlore.dev> <31197.rc148825933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31197#discussion_r148850406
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

well. but this approach does not work either:

```console
$ cat ./test
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p 'python3.withPackages(ps: [ps.numpy])'
import numpy
$ ./test
error: syntax error, unexpected $undefined, at (string):1:94
```
