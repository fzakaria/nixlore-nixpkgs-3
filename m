From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.{colorcet,pytest-mpl}: fix & re-enable all tests on darwin
Date: Sat, 07 Sep 2019 16:50:27 +0000
Message-ID: <68260.rc321975908@nixpkgs.nixlore.dev>
In-Reply-To: <68260.patch.daebef59d6a2@nixpkgs.nixlore.dev>
References: <68260@nixpkgs.nixlore.dev> <68260.patch.daebef59d6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68260#discussion_r321975908
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorcet/default.nix b/pkgs/development/python-modules/colorcet/default.nix
> @@ -34,9 +34,9 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>      mkdir -p $HOME/.config/matplotlib
>      echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
> +    ln -s $HOME/.config/matplotlib $HOME/.matplotlib

nice catch! can we use just use `$HOME/.matplotlib`? i.e `echo "backend: ps" > $HOME/.matplotlib/matplotlibrc`
