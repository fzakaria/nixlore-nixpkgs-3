From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 13:42:50 +0000
Message-ID: <54425.rc250608901@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250536562@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250536562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250608901
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    rm weasyprint/tests/test_{api,pdf,unicode}.py
> +    rm weasyprint/tests/test_layout/test_inline.py
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/weasyprint \
> +      --set LD_LIBRARY_PATH $LD_LIBRARY_PATH

Oh, tests broke due to line length, is it better to patch in an increase to `max-line-length` or just disable `flake8` tests altogether. If it's better to disable it, should I remove the reference to it as a dependency as well?
