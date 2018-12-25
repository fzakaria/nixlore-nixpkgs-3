From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Tue, 25 Dec 2018 17:55:25 +0000
Message-ID: <52654.rc243920571@nixpkgs.nixlore.dev>
In-Reply-To: <52654.rc243738606@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.rc243738606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r243920571
X-GitHub-Login: tg-x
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

sed also does regexp which is used in this case, I merged it now into one command per file
