From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 22:59:58 +0000
Message-ID: <63504.rc295557123@nixpkgs.nixlore.dev>
In-Reply-To: <63504.rc295503889@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev> <63504.rc295503889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504#discussion_r295557123
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
> +  };
> +
> +  doCheck = false;

Certainly if they're interrelated, I'd combine your PRs together.

The maintainers list? I don't know - I never had any issue adding myself, in fact I was nagged for creating packages and leaving them maintainerless. I think there's probably a stronger case to add yourself to the maintainers list if you're adding a slew of packages together which you're maintaining.

When it comes to getting tests working, I have two main tricks/pieces of advice:
1. Many pypi packages don't include the test suite, in this case you can pull the source directly from the repo with e.g. `fetchFromGitHub`.
2. A great source for "how am I supposed to get the tests running from scratch for this project?" is looking at the project's CI configuration. `.travis.yml`s, `tox.ini`s, `appveyor.yml`s etc.
