From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 13:51:15 +0000
Message-ID: <54425.rc249785973@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249670124@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249670124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249785973
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  checkInputs = [
> +    pytestcov
> +    pytest-isort
> +    pytest-flake8
> +  ];
> +
> +  preCheck = ''
> +    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${lib.makeLibraryPath [ glib pango ]}"

`glib` and `pango` are specifically needed for the tests to succeed, though looking at the external dependencies, `cairo` and `gdk_pixbuf` are needed for it to execute.
