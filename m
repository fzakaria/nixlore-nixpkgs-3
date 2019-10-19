From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:36:41 +0000
Message-ID: <71389.rc336741980@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.c3ac0136e166@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.c3ac0136e166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336741980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, dnspython
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "stups-cli-support";
> +  version = "1.1.20";
> +  doCheck = false;

we heavily prefer to add tests, this way can be sure a package still works, even when we bump dependencies. If the pypi package doesn't have it, then please retrieve from github using `fectchFromGitHub`.
