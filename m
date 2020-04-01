From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:52:49 +0000
Message-ID: <61253.rc401311888@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.34aeb26f787c@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.34aeb26f787c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401311888
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -35,7 +35,7 @@ buildPythonPackage rec {
>      export IMAGEIO_USERDIR="$TMP"
>      export IMAGEIO_NO_INTERNET="true"
>      export HOME="$(mktemp -d)"
> -    py.test
> +    py.test -k "not test_get_exe_env"

(optional) This can be using `pytestCheckHook`
