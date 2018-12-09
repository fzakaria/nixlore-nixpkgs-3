From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sun, 09 Dec 2018 10:22:24 +0000
Message-ID: <51731.rc240031261@nixpkgs.nixlore.dev>
In-Reply-To: <51731.patch.0890aa4d6af9@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.patch.0890aa4d6af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240031261
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mockito/default.nix b/pkgs/development/python-modules/mockito/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkInputs = [ pytest numpy ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Spying framework";

While the [README of the mockito-python](https://github.com/kaste/mockito-python/blob/1.1.1/README.rst) indeed calls it a "spying framework", I think that label is somewhat confusing out of context. It's only for "spying" on the system-under-test, specifically how that uses the provided mocks, partial mocks and stubs. It's not for spying on, say, people or organizations.

Thus I'd go with how the [Java library](https://github.com/mockito/mockito) [of the same name](https://site.mockito.org/) calls itself: A "mocking framework".
