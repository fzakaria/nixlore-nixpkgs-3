From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.{colorcet,pytest-mpl}: fix & re-enable all tests on darwin
Date: Sat, 07 Sep 2019 17:00:22 +0000
Message-ID: <68260.rc321976268@nixpkgs.nixlore.dev>
In-Reply-To: <68260.rc321975908@nixpkgs.nixlore.dev>
References: <68260@nixpkgs.nixlore.dev> <68260.rc321975908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68260#discussion_r321976268
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorcet/default.nix b/pkgs/development/python-modules/colorcet/default.nix
> @@ -34,9 +34,9 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>      mkdir -p $HOME/.config/matplotlib
>      echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
> +    ln -s $HOME/.config/matplotlib $HOME/.matplotlib

Mmmmno, it doesn't appear to pay any attention to that.
