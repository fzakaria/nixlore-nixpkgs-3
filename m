From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Thu, 11 Jul 2019 16:37:16 +0000
Message-ID: <64462.rc302639894@nixpkgs.nixlore.dev>
In-Reply-To: <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r302639894
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -16,13 +17,18 @@ buildPythonPackage rec {
> [...]
> +  checkInputs = [ pytest unittest2 mock ];
>    propagatedBuildInputs = [ pkgs.graphviz pyparsing ];
>  
> -  checkPhase = ''
> -    mkdir test/my_tests
> -    py.test test
> -  '';
> +  checkPhase = "py.test test";

```suggestion
  checkPhase = "pytest test";
```

legacy command
