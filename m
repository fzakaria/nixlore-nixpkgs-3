From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 15:36:20 +0000
Message-ID: <76677.rc362017810@nixpkgs.nixlore.dev>
In-Reply-To: <76677.rc361887071@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev> <76677.rc361887071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#discussion_r362017810
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
> @@ -31,33 +31,13 @@ buildPythonPackage rec {
> [...]
> -    '';
> -  in ''
> -    cp -f ${config} config.ini
> -
> -    # pytest tests fail
> -    # pytest tests/
> -  '';
> +  dontUseSetuptoolsCheck = true;

`doCheck` is not respected. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh#L15
