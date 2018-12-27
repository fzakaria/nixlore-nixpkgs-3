From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Thu, 27 Dec 2018 19:43:57 +0000
Message-ID: <52647.rc244215172@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc244172661@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc244172661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244215172
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, pythonPackages }:

it fails with python3 to read source code written in python 2 (nixops for example)
```pain@Greed:~/Documents/nixpkgs€ /nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/bin/pipreqs ~/Documents/nixops/
ERROR: Failed on file: /home/pain/Documents/nixops/nix/generate-ec2-properties.py
Traceback (most recent call last):
  File "/nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/bin/.pipreqs-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/lib/python3.7/site-packages/pipreqs/pipreqs.py", line 396, in main
    init(args)
  File "/nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/lib/python3.7/site-packages/pipreqs/pipreqs.py", line 341, in init
    extra_ignore_dirs=extra_ignore_dirs)
  File "/nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/lib/python3.7/site-packages/pipreqs/pipreqs.py", line 91, in get_all_imports
    raise exc
  File "/nix/store/08db51gd6f2j1gzq9jcw74z6nxf5dzh9-pipreqs-0.4.9/lib/python3.7/site-packages/pipreqs/pipreqs.py", line 77, in get_all_imports
    tree = ast.parse(contents)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/ast.py", line 35, in parse
    return compile(source, filename, mode, PyCF_ONLY_AST)
  File "<unknown>", line 23
    print '{'
            ^
SyntaxError: Missing parentheses in call to 'print'. Did you mean print('{')?
```
