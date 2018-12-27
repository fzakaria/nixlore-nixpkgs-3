From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Thu, 27 Dec 2018 15:21:52 +0000
Message-ID: <52654.rc244172299@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r244172299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -13,29 +12,46 @@
> [...]
> +    # conflict between WSGIProxy & WSGIProxy2 required by webtest
> +    # (which is required by pyramid_hawkauth)
> +    sed -i "s/WSGIProxy.*//" requirements.txt
> +    sed -i "s/'wsgiproxy',//" setup.py
> +
> +    # since we disabled tests (which would need WSGIProxy)
> +    # lets get rid of the rest of the test dependencies as well:
> +    sed -i "s/unittest2.*//; s/webtest.*//; s/testfixtures.*//" requirements.txt

I don't see a need for patching `requirements.txt`. Then you can use `substituteInPlace` after all.
