From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stestr: init at 2.6.0
Date: Sun, 23 Feb 2020 18:18:25 +0000
Message-ID: <78879.rc383026617@nixpkgs.nixlore.dev>
In-Reply-To: <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
References: <78879@nixpkgs.nixlore.dev> <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78879#discussion_r383026617
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +  pythonCheckImports = [ "stestr" ];
> +  checkPhase = ''
> +    export PATH=$out/bin:$PATH  # add stestr to path
> +    export HOME=$(mktemp -d)    # some tests require home for tempfiles
> +    stestr init # for test_load.py
> +    pytest \
> +      --ignore-glob='**/test_sql.py'  # requires subunit2sql

```suggestion
      --ignore-glob='**/test_sql.py'  # requires subunit2sql
    runHook postCheck
```
