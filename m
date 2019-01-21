From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:34:04 +0000
Message-ID: <54425.rc249594744@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.ee2161c5e82b@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.ee2161c5e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249594744
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rrch478ww6ipmh3617sb2jzwsq4w7pjcck869p35zb0mk5fr9aq";
> +  };
> +
> +  # A useless patch, since flake8 tests are going to fail anyway
> +  patches = [
> +    ./include-dot-flake8.patch

Why did you include it, then? Just get rid of all comments regarding flake8, no need to test for code quality in nixpkgs.
