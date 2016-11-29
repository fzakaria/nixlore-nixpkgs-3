From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Tue, 29 Nov 2016 06:41:30 +0000
Message-ID: <14237.rc89949028@nixpkgs.nixlore.dev>
In-Reply-To: <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev> <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#discussion_r89949028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5865,6 +5865,48 @@ in modules // {
> [...]
> +
> +        # Create a wrapper script for each of the python scripts that
> +        # the SDK  provides. For example, `dev_appserver.py` becomes
> +        # `google-app-engine-python-dev-appserver`.
> +        for f in $(find $out/lib/${python.libPrefix}/site-packages -maxdepth 1 -type f -regex ".*/[a-z][^/]*.py"); do
> +          makeWrapper $f \
> +            $out/bin/google-app-engine-python-$(basename $f | sed s/_/-/ | sed s/\.py//) \
> +            --prefix PATH : ${pkgs.python27Full}/bin

in any case, don't use another Python interpreter than the one that's in the package set, so use `python`, not `pkgs.pythonXX`. Nowadays the default interpreter includes all modules except `tkinter`. If you do need `tkinter`, add it to the `propagatedBuildInputs`.
