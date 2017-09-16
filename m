From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trollius: fix tests
Date: Sat, 16 Sep 2017 12:33:37 +0000
Message-ID: <29444.rc139285603@nixpkgs.nixlore.dev>
In-Reply-To: <29444.patch.720bfb85603e@nixpkgs.nixlore.dev>
References: <29444@nixpkgs.nixlore.dev> <29444.patch.720bfb85603e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29444#discussion_r139285603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trollius/default.nix b/pkgs/development/python-modules/trollius/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # Some of the tests fail on darwin with `error: AF_UNIX path too long'
> +  # because of the *long* path names for sockets
> +  patchPhase = lib.optionalString stdenv.isDarwin ''
> +      sed -i -e "s|test_create_ssl_unix_connection|skip_test_create_ssl_unix_connection|" tests/test_events.py
> +      sed -i -e "s|test_create_unix_connection|skip_test_create_unix_connection|" tests/test_events.py
> +      sed -i -e "s|test_create_unix_connection|skip_test_create_unix_connection|" tests/test_events.py
> +      sed -i -e "s|test_create_unix_connection|skip_test_create_unix_connection|" tests/test_events.py

why are those lines repeated?
