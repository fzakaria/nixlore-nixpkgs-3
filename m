From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:05:28 +0000
Message-ID: <45890.rc214510820@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.225b8de73dd0@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.225b8de73dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jinja/default.nix b/pkgs/development/python-modules/sphinx-jinja/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ pbr ];
> +  checkInputs = [ sphinx-testing nose glibcLocales ];
> +  propagatedBuildInputs = [ sphinx ];
> +  checkPhase = ''
> +    # Zip (epub) does not support files with epoch timestamp
> +    LC_ALL="en_US.UTF-8" nosetests -e test_build_epub
> +  '';
> +  meta = with lib; {

Please and some blank lines to make this more readable.
