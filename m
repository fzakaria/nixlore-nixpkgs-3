From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoman: init at 3.4.0
Date: Fri, 24 Aug 2018 17:00:14 +0000
Message-ID: <45570.rc212691551@nixpkgs.nixlore.dev>
In-Reply-To: <45570.patch.2abe3956e46b@nixpkgs.nixlore.dev>
References: <45570@nixpkgs.nixlore.dev> <45570.patch.2abe3956e46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45570#discussion_r212691551
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      python-dateutil pyxdg tabulate urwid ];
> +
> +  checkInputs = with python3.pkgs;
> +    [ flake8 flake8-import-order freezegun hypothesis pytest pytestrunner pytestcov ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/todo" --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive \
> +    --set CHARSET=en_us.UTF-8

should be `--set CHARSET en_us.UTF-8`.  (the `=` is wrong). Maybe that causes the eval error.

Also this creates two layers of wrappers (because `buildPythonApplication` already creates one) which is ugly.
A better solution may be to use `makeWrapperArgs = [ "--set LOCALE_ARCHIVE ..." "--set CHARSET ..." ];` instead of the `makeWrapper`, see other examples in nixpkgs.
