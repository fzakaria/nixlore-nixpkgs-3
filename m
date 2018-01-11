From: "dzabraev" <dzabraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 10:05:43 +0000
Message-ID: <33715.rc160910094@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889450@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160910094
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

Yes it is. Without setting this variable tests will fail. Where should I put this variable definition?

Without this variable tests fail, if this variable will be visible only during tests execution,
runtime execution may fail too without LC_ALL.
