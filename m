From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.graphviz: hardcode path to graphviz's bin/
Date: Thu, 20 Dec 2018 18:51:18 +0000
Message-ID: <52523.rc243379830@nixpkgs.nixlore.dev>
In-Reply-To: <52523.rc242923651@nixpkgs.nixlore.dev>
References: <52523@nixpkgs.nixlore.dev> <52523.rc242923651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52523#discussion_r243379830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphviz/default.nix b/pkgs/development/python-modules/graphviz/default.nix
> @@ -14,7 +18,20 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ pkgs.graphviz ];
> +  postPatch = ''
> +    substituteInPlace graphviz/backend.py \
> +      --replace "cmd = [" "cmd = ['${graphviz}/bin/' + "
> +    substituteInPlace tests/test_backend.py \
> +      --replace "assert_called_once_with(['dot'" "assert_called_once_with(['${graphviz}/bin/dot'" \
> +      --replace "@pytest.mark.usefixtures('empty_path')" "@pytest.mark.skip(reason='empty $PATH has no effect')" \
> +      --replace "assert capsys.readouterr() == (''', ''')" "" # Fontconfig error: cannot load default config file

If I'm providing a patch anyway, I don't see any advantage in using `-k`. I'll switch to using a patch in the next days.
