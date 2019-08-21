From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdis: 4.0.1 -> 4.0.3
Date: Wed, 21 Aug 2019 17:34:42 +0000
Message-ID: <67133.rc316310314@nixpkgs.nixlore.dev>
In-Reply-To: <67133.rc316144521@nixpkgs.nixlore.dev>
References: <67133@nixpkgs.nixlore.dev> <67133.rc316144521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67133#discussion_r316310314
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -1,28 +1,35 @@
> [...]
> +  ];
> +
>    checkInputs = [ pytest ];
>    propagatedBuildInputs = [ six click ];
>  
>    checkPhase = ''
> -    make check
> +    pytest

Yes sure, I do entirely realize that there are some tests outside, but clearly, some tests are located in the `pytest` directory:

```
$ tree pytest/
pytest/
├── Makefile
├── test_bytecode.py
├── test_disasm.py
├── test_instructions.py
├── test_load_file.py
├── test_opcode.py
├── test_std.py
├── testdata
│   ├── big_dict-3.6.right
│   ├── fstring-3.6.right
│   ├── multi-fn-2.7.pyc
│   ├── multi-fn-3.6.pyc
│   ├── multi-fn.py
│   ├── pypy_lambda.right
│   └── raise-3.0.right
└── todo-test.py

1 directory, 15 files
```

As far as I can see, there are tests in `test`, `pytest` and probably some in `test_unit`
