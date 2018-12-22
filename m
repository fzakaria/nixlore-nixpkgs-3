From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Sat, 22 Dec 2018 14:51:39 +0000
Message-ID: <52654.rc243738606@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r243738606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -13,29 +11,40 @@
> [...]
> +
> +    # since we disabled tests (which would need WSGIProxy) lets get rid of the rest of the test dependencies as well:
> +    sed -i "s/unittest2.*//" requirements.txt
> +    sed -i "s/'unittest2',//" setup.py
> +    sed -i "s/webtest.*//" requirements.txt
> +    sed -i "s/'webtest',//" setup.py
> +    sed -i "s/testfixtures.*//" requirements.txt
> +    sed -i "s/, 'testfixtures'//" setup.py

I'd prefer using `substituteInPlace`. That way, you'll also have a single command for every file.
