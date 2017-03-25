From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Sat, 25 Mar 2017 18:01:20 +0000
Message-ID: <14237.rc108041584@nixpkgs.nixlore.dev>
In-Reply-To: <14237.rc89949028@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev> <14237.rc89949028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#discussion_r108041584
X-GitHub-Login: chris-martin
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

Google App Engine only works with Python 2.7.9 (and now also 3.5.2).
