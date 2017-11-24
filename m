From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jupyterhub - the sequel
Date: Fri, 24 Nov 2017 21:12:09 +0000
Message-ID: <31950.rc153026733@nixpkgs.nixlore.dev>
In-Reply-To: <31950.rc152715785@nixpkgs.nixlore.dev>
References: <31950@nixpkgs.nixlore.dev> <31950.rc152715785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31950#discussion_r153026733
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    alembic ipython jinja2 pamela python-oauth2 requests sqlalchemy tornado
> +    traitlets
> +  ];
> +
> +  # Disable tests because they take an excessive amount of time to complete.

I let it run for about 20 minutes. The build logs showed that some routes were being hit, so presumably the tests were running (because what else could be making requests within the build environment?). At 20 minutes in, and with a mere 5 or 6 lines of "GET / [... blah ...]" in the build log, I gave up on waiting. I don't know what the tests were doing, but they seemed to be doing it a glacial pace.
