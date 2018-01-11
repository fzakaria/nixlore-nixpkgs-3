From: "dzabraev" <dzabraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 19:03:28 +0000
Message-ID: <33715.rc161046320@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889450@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r161046320
X-GitHub-Login: dzabraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff_cover/default.nix b/pkgs/development/python-modules/diff_cover/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  six, inflect, mock, nose, coverage, pycodestyle, flake8, pyflakes, git,
> +  pylint, pydocstyle }:
> +
> +buildPythonPackage rec {
> +  pname = "diff_cover";
> +  version = "1.0.2";
> +
> +  LC_ALL = "en_US.UTF-8";

This package supply some executable files. If I wrap this executables with `makeWrapper` and set `LC_ALL` in wrapper?
