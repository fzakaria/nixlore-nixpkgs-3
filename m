From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.graphviz: hardcode path to graphviz's bin/
Date: Tue, 25 Dec 2018 14:01:49 +0000
Message-ID: <52523.rc243911046@nixpkgs.nixlore.dev>
In-Reply-To: <52523.rc242923651@nixpkgs.nixlore.dev>
References: <52523@nixpkgs.nixlore.dev> <52523.rc242923651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52523#discussion_r243911046
X-GitHub-Login: jtojnar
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

See https://github.com/NixOS/nixpkgs/blob/3b19fa97455081f26c675cf001e8decc5f9c14ca/pkgs/development/libraries/pango/default.nix#L31-L34 for the fontconfig error
