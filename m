From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Mon, 08 Jul 2019 23:51:34 +0000
Message-ID: <64462.rc301345834@nixpkgs.nixlore.dev>
In-Reply-To: <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r301345834
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -16,13 +17,17 @@ buildPythonPackage rec {
> [...]
> +  buildInputs = [ pytest unittest2 mock ];
>    propagatedBuildInputs = [ pkgs.graphviz pyparsing ];
>  
> -  checkPhase = ''
> -    mkdir test/my_tests
> -    py.test test
> -  '';
> +  checkPhase = "${pytest}/bin/py.test test";

It wasn't being found because pytest needs to be a checkInput.
```suggestion
  checkPhase = "py.test test";
```
